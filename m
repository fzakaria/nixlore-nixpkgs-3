From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.create-react-app doesn't work
Date: Mon, 01 Jun 2020 18:09:01 +0000
Message-ID: <88712.c637020921@nixpkgs.nixlore.dev>
In-Reply-To: <88712@nixpkgs.nixlore.dev>
References: <88712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88712#issuecomment-637020921
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, create-react-app is copying the `yarn.lock` file from `/nix/store/...-node_create-react-app-3.4.1/lib/node_modules/create-react-app/yarn.lock.cached` as seen in [createReactApp.js#L282](https://github.com/facebook/create-react-app/blob/285f9cb4f7f29c1a62454888da464f0b0e0b3843/packages/create-react-app/createReactApp.js#L282)
and the error log that stays in `hello-world/yarn-error.log`
```
Arguments:
  /nix/store/msd1s375lxlvqyili2mzkx8xws25fv9f-nodejs-12.17.0/bin/node /nix/store/4pg74ydr493i7kwfxdzkp325jc2b0mdx-yarn-1.22.4/bin/yarnpkg add --exact react react-dom react-scripts cra-template --cwd /home/alab/ws/test-n2sh/hello-world

<snip>

Trace:
  Error: EACCES: permission denied, open '/home/alab/ws/test-n2sh/hello-world/yarn.lock'
```
