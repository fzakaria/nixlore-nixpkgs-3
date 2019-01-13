From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Webpack-cli: init at 3.1.2
Date: Sun, 13 Jan 2019 20:07:43 +0000
Message-ID: <51324.c453861300@nixpkgs.nixlore.dev>
In-Reply-To: <51324@nixpkgs.nixlore.dev>
References: <51324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51324#issuecomment-453861300
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which for some reason does not work on its own and wanted to download webpack-cli in my home

@P-E-Meunier still doesn't work for me with your PR:

`sudo nixos-rebuild switch -I nixpkgs=.`

  $ webpack-cli
```
/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/bin/cli.js:235
				throw err;
				^

Error: Cannot find module 'webpack'
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:581:15)
    at Function.Module._load (internal/modules/cjs/loader.js:507:25)
    at Module.require (internal/modules/cjs/loader.js:637:17)
    at require (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/node_modules/v8-compile-cache/v8-compile-cache.js:159:20)
    at Object.<anonymous> (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/bin/convert-argv.js:7:24)
    at Module._compile (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/node_modules/v8-compile-cache/v8-compile-cache.js:178:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:700:10)
    at Module.load (internal/modules/cjs/loader.js:599:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:538:12)
    at Function.Module._load (internal/modules/cjs/loader.js:530:3)
    at Module.require (internal/modules/cjs/loader.js:637:17)
    at require (internal/modules/cjs/helpers.js:22:18)
    at yargs.parse (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/bin/cli.js:232:14)
    at Object.parse (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/node_modules/yargs/yargs.js:567:18)
    at /nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/bin/cli.js:210:8
    at Object.<anonymous> (/nix/store/iky8gjl0034w13q04kf5v24a370h5ys7-node-webpack-cli-3.2.1/lib/node_modules/webpack-cli/bin/cli.js:500:3)
    at Module._compile (internal/modules/cjs/loader.js:689:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:700:10)
    at Module.load (internal/modules/cjs/loader.js:599:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:538:12)
    at Function.Module._load (internal/modules/cjs/loader.js:530:3)
    at Function.Module.runMain (internal/modules/cjs/loader.js:742:12)
    at startup (internal/bootstrap/node.js:283:19)
    at bootstrapNodeJSCore (internal/bootstrap/node.js:743:3)
```
  $ webpack
```
One CLI for webpack must be installed. These are recommended choices, delivered as separate packages:
 - webpack-cli (https://github.com/webpack/webpack-cli)
   The original webpack full-featured CLI.
We will use "npm" to install the CLI via "npm install -D".
Do you want to install 'webpack-cli' (yes/no): no
You need to install 'webpack-cli' to use webpack via CLI.
You can also install the CLI manually.
```
