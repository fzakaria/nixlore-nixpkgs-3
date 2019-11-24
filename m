From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 15:44:39 +0000
Message-ID: <73570.c557900632@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-557900632
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk Not sure that is working for me. My motivation is around not having to `yarn add bs-platform` (which is quite slow). Even if I install Nix bs-platform globally, then AFAICT `yarn` will go ahead and install a new copy of `bsb` under `node_modules/`:
```
> whereis bsb
bsb: /nix/store/qi30rksa95lscnh12m0sxaid8srj8rkj-user-environment/bin/bsb
> yarn
yarn install v1.17.3
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
[4/4] Building fresh packages...
Done in 134.67s.
> yarn run bsb
yarn run v1.17.3
$ /home/gamble/dev/reason-react/my-react-app/node_modules/.bin/bsb
bsb: no work to do.
Done in 0.10s.
```
The above is using the reason-react boilerplate. package.json contains:
```json
"dependencies": {
  "react": "^16.8.1",
  "react-dom": "^16.8.1",
  "reason-react": ">=0.7.0"
},
"devDependencies": {
  "bs-platform": "^6.2.1",
  "moduleserve": "^0.8.4"
}
```
If I initialize my project with `bsb` then it'll symlink inside `node_modules/`, but that's not super useful for sharing environments:
```
> bsb -init my-react-app -theme react-hooks
Making directory my-react-app
Symlink bs-platform in /home/gamble/dev/reason-react/my-react-app 
> cd my-react-app/
> tree
.
├── bsconfig.json
├── node_modules
│   └── bs-platform -> /nix/store/rna07005x2vx9w66kckz40zrzx9zy1mh-bs-platform-6.2.1
├── package.json
```
Note that with the symlinked version above `npm install` takes ~1 second compared with ~130s when it has to install bs-platform from scratch. I found `yarn` overrides the symlink so doesn't work the same way.
