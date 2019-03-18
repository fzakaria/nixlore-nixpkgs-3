From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Mon, 18 Mar 2019 15:27:25 +0000
Message-ID: <57838.c473959486@nixpkgs.nixlore.dev>
In-Reply-To: <57838@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#issuecomment-473959486
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__Solved. Not relevant anymore.__
```
❯ nix-build -E 'with import <nixpkgs> { }; callPackage ./riot-desktop.nix { }'
these derivations will be built:
  /nix/store/0fd7zfkpw7bnajrwiy38v4k6g528b3l2-riot-desktop.drv
building '/nix/store/0fd7zfkpw7bnajrwiy38v4k6g528b3l2-riot-desktop.drv'...
unpacking sources
unpacking source archive /nix/store/2i6vn4zh02d1075lvhrhbg5fz4cmkw4q-source
source root is source
patching sources
configuring
building
yarn run v1.9.4
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
$ yarn build:js-sdk && yarn build:react-sdk && yarn reskindex && yarn build:res && yarn build:bundle --offline --frozen-lockfile --ignore-engines --ignore-scripts
warning Cannot find a suitable global folder. Tried these: "/usr/local, /homeless-shelter/.yarn"
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
$ node scripts/yarn-sub.js matrix-js-sdk start:init
warning Cannot find a suitable global folder. Tried these: "/usr/local, /homeless-shelter/.yarn"
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
$ babel -s -d lib src
warning Cannot find a suitable global folder. Tried these: "/usr/local, /homeless-shelter/.yarn"
Error: EACCES: permission denied, open 'lib/ReEmitter.js.map'
    at Object.fs.openSync (fs.js:646:18)
    at fs.writeFileSync (fs.js:1299:33)
    at outputFileSync (/nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/output-file-sync/index.js:45:3)
    at write (/nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/babel-cli/lib/babel/dir.js:30:7)
    at handleFile (/nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/babel-cli/lib/babel/dir.js:43:7)
    at /nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/babel-cli/lib/babel/dir.js:61:9
    at Array.forEach (<anonymous>)
    at handle (/nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/babel-cli/lib/babel/dir.js:59:29)
    at Array.forEach (<anonymous>)
    at module.exports (/nix/store/x37l0acmjqws5ycixk4fvdrvgwq3vg11-riot-web-modules-1.0.3/node_modules/babel-cli/lib/babel/dir.js:69:15)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
child_process.js:650
    throw err;
    ^

Error: Command failed: yarn start:init
    at checkExecSyncError (child_process.js:607:13)
    at Object.execSync (child_process.js:647:13)
    at Object.<anonymous> (/build/source/scripts/yarn-sub.js:18:15)
    at Module._compile (module.js:653:30)
    at Object.Module._extensions..js (module.js:664:10)
    at Module.load (module.js:566:32)
    at tryModuleLoad (module.js:506:12)
    at Function.Module._load (module.js:498:3)
    at Function.Module.runMain (module.js:694:10)
    at startup (bootstrap_node.js:204:16)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
builder for '/nix/store/0fd7zfkpw7bnajrwiy38v4k6g528b3l2-riot-desktop.drv' failed with exit code 1
error: build of '/nix/store/0fd7zfkpw7bnajrwiy38v4k6g528b3l2-riot-desktop.drv' failed
```
From #riot:matrix.org:
> Dave Official Matrix.org Team:
> Notkea: so riot's build script does unconventional things in that it builds js-sdk and react-sdk too
> so that when you're developin those projects stay up to date
> and unfortunately I suspect that's biting you here because the nixos package build thingy is, very reasonably, not letting it write over a file from another package
> so I suspect if you ran the last 3 steps of 'build' (ie. yarn reskindex && yarn build:res && yarn build:bundle ) it would work
> although obviously be depending on details of the build system and therefore prone to breaking when we change stuff
> also caution: it's possible we might change bit of the build process like this in the not-too-distant future
