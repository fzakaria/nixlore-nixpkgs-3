From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coc: init at 19.02.2019
Date: Thu, 21 Feb 2019 22:59:01 +0000
Message-ID: <56091.c466202912@nixpkgs.nixlore.dev>
In-Reply-To: <56091@nixpkgs.nixlore.dev>
References: <56091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56091#issuecomment-466202912
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an ran into a few problems. I added the generated derivation to the `buildInputs` and changed the call to `node2nix` a bit:
``` sh
node2nix -8 package.json --composition node.nix --node-env ./../../../../development/node-packages/node-env.nix
```
Building that fails however, because it tries to access a file that is in the source of coc:
```
npm ERR! path /nix/store/yq146kwp1kdpm6nq6g73adnf20frmmfj-node-coc.nvim-0.0.55/lib/node_modules/coc.nvim/bin/server.js
npm ERR! code ENOENT
npm ERR! errno -2
npm ERR! syscall chmod
npm ERR! enoent ENOENT: no such file or directory, chmod '/nix/store/yq146kwp1kdpm6nq6g73adnf20frmmfj-node-coc.nvim-0.0.55/lib/node_modules/coc.nvim/bin/server.js'
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent
```
I think the approach needs to be changed to something similar to what LanguageClient-neovim does on `overrides.nix`: Do the entire definition of the plugin in `overrides.nix`. Look at `tools/networking/airfield/default.nix` for more inspiration.
