From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchwork: init at 3.8.0 (WIP)
Date: Tue, 31 Oct 2017 21:08:44 +0000
Message-ID: <31052.c340907306@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052#issuecomment-340907306
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I feel we're getting closer:

```
  CXX(target) Release/obj.target/leveldown/src/database_async.o
  CXX(target) Release/obj.target/leveldown/src/iterator.o
  CXX(target) Release/obj.target/leveldown/src/iterator_async.o
  CXX(target) Release/obj.target/leveldown/src/leveldown.o
  CXX(target) Release/obj.target/leveldown/src/leveldown_async.o
  SOLINK_MODULE(target) Release/obj.target/leveldown.node
  COPY Release/leveldown.node
make: Leaving directory '/nix/store/njhza98w027m0ir6jgpxxmi4fk8xsxgs-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/level/node_modules/leveldown/build'

> typechecker@2.0.8 preinstall /nix/store/njhza98w027m0ir6jgpxxmi4fk8xsxgs-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/i18n/node_modules/messageformat/node_modules/watchr/node_modules/extendr/node_modules/typechecker
> node ./cyclic.js


> typechecker@2.0.8 preinstall /nix/store/njhza98w027m0ir6jgpxxmi4fk8xsxgs-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/i18n/node_modules/messageformat/node_modules/watchr/node_modules/extract-opts/node_modules/typechecker
> node ./cyclic.js


> sodium-native@1.10.3 install /nix/store/njhza98w027m0ir6jgpxxmi4fk8xsxgs-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/patchcore/node_modules/ssb-client/node_modules/multiserver/node_modules/secret-handshake/node_modules/chloride/node_modules/sodium-native
> node-gyp-build "node preinstall.js" "node postinstall.js"

sh: node-gyp-build: command not found

npm ERR! Linux 4.13.7
npm ERR! argv "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/bin/node" "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/0q0jap5qcmls50grf0pkgfbiph6yj86s-node-sources" "--production" "rebuild"
npm ERR! node v6.11.5
npm ERR! npm  v3.10.10
npm ERR! file sh
npm ERR! code ELIFECYCLE
npm ERR! errno ENOENT
npm ERR! syscall spawn
npm ERR! sodium-native@1.10.3 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! spawn ENOENT
npm ERR! 
npm ERR! Failed at the sodium-native@1.10.3 install script 'node-gyp-build "node preinstall.js" "node postinstall.js"'.
npm ERR! Make sure you have the latest version of node.js and npm installed.
npm ERR! If you do, this is most likely a problem with the sodium-native package,
npm ERR! not with npm itself.
npm ERR! Tell the author that this fails on your system:
npm ERR!     node-gyp-build "node preinstall.js" "node postinstall.js"
npm ERR! You can get information on how to open an issue for this project with:
npm ERR!     npm bugs sodium-native
npm ERR! Or if that isn't available, you can get their info via:
npm ERR!     npm owner ls sodium-native
npm ERR! There is likely additional logging output above.

npm ERR! Please include the following file with any support request:
npm ERR!     /nix/store/njhza98w027m0ir6jgpxxmi4fk8xsxgs-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/npm-debug.log
builder for ‘/nix/store/z16x4mzldvx5mmcnqcc2y2qx461a5z74-node-ssb-patchwork-3.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/z16x4mzldvx5mmcnqcc2y2qx461a5z74-node-ssb-patchwork-3.8.0.drv’ failed
```

Error on 8a755f7

I don't know what `node-gyp-build` is...
