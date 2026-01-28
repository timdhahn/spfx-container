FROM node:22

RUN npm install -g pnpm @rushstack/heft yo @microsoft/generator-sharepoint@1.22.1

WORKDIR /usr/app

COPY package.json ./

#RUN pnpm i --frozen-lockfile

COPY . .

EXPOSE 4321 35729

ENV NERVE_HOST=0.0.0.0

CMD ["npm", "run", "start"]
