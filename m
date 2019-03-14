From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.scuttlebot won't build on Darwin
Date: Thu, 14 Mar 2019 10:07:02 +0000
Message-ID: <57631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57631
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
> level@4.0.0 postinstall /nix/store/ad5mdlvh9jdy2mqp04fhqiaj0af4gnpa-node-scuttlebot-13.2.2/lib/node_modules/scuttlebot/node_modules/level
> opencollective-postinstall || exit 0

sh: opencollective-postinstall: command not found

> leveldown@4.0.1 install /nix/store/ad5mdlvh9jdy2mqp04fhqiaj0af4gnpa-node-scuttlebot-13.2.2/lib/node_modules/scuttlebot/node_modules/leveldown
> prebuild-install || node-gyp rebuild

sh: prebuild-install: command not found
No receipt for 'com.apple.pkg.CLTools_Executables' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLILeo' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLI' found at '/'.

gyp: No Xcode or CLT version detected!
gyp ERR! configure error 
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack     at ChildProcess.onCpExit (/nix/store/70dmn2lwih4m3jryvf74j8rsp33kpzkd-nodejs-10.15.0/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:345:16)
gyp ERR! stack     at ChildProcess.emit (events.js:182:13)
gyp ERR! stack     at Process.ChildProcess._handle.onexit (internal/child_process.js:240:12)
gyp ERR! System Darwin 18.2.0
gyp ERR! command "/nix/store/70dmn2lwih4m3jryvf74j8rsp33kpzkd-nodejs-10.15.0/bin/node" "/nix/store/70dmn2lwih4m3jryvf74j8rsp33kpzkd-nodejs-10.15.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gyp ERR! cwd /nix/store/ad5mdlvh9jdy2mqp04fhqiaj0af4gnpa-node-scuttlebot-13.2.2/lib/node_modules/scuttlebot/node_modules/leveldown
gyp ERR! node -v v10.15.0
gyp ERR! node-gyp -v v3.8.0
gyp ERR! not ok 
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! leveldown@4.0.1 install: `prebuild-install || node-gyp rebuild`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the leveldown@4.0.1 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-node-scuttlebot-13.2.2.drv-0/.npm/_logs/2019-03-13T20_49_10_219Z-debug.log
note: keeping build directory '/private/tmp/nix-build-node-scuttlebot-13.2.2.drv-0'
builder for '/nix/store/2jy1rhkygf7xab624ryrz0ynkrdbr0w6-node-scuttlebot-13.2.2.drv' failed with exit code 1
error: build of '/nix/store/2jy1rhkygf7xab624ryrz0ynkrdbr0w6-node-scuttlebot-13.2.2.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57631
