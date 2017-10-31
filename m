From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchwork: init at 3.8.0 (WIP)
Date: Tue, 31 Oct 2017 20:00:13 +0000
Message-ID: <31052.c340889103@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052#issuecomment-340889103
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`disasm` on IRC  told me that I need to add the patchwork repository to the node package json file (also the v4 one?) and regenerate the files...

but after that:
```
nix-build -A nodePackages.ssb-patchwork-undefined
```
fails with
```
[...]
  CXX(target) Release/obj.target/spellchecker/src/transcoder_posix.o
  SOLINK_MODULE(target) Release/obj.target/spellchecker.node
  COPY Release/spellchecker.node
make: Leaving directory '/nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/@paulcbetts/spellchecker/build'

> keyboard-layout@2.0.13 install /nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/keyboard-layout
> node-gyp rebuild

make: Entering directory '/nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/keyboard-layout/build'
  CXX(target) Release/obj.target/keyboard-layout-manager/src/keyboard-layout-manager-linux.o
In file included from ../src/keyboard-layout-manager-linux.cc:1:0:
../src/keyboard-layout-manager.h:7:22: fatal error: X11/Xlib.h: No such file or directory
 #include <X11/Xlib.h>
                      ^
compilation terminated.
make: *** [keyboard-layout-manager.target.mk:96: Release/obj.target/keyboard-layout-manager/src/keyboard-layout-manager-linux.o] Error 1
make: Leaving directory '/nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/keyboard-layout/build'
gyp ERR! build error 
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack     at ChildProcess.onExit (/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:276:23)
gyp ERR! stack     at emitTwo (events.js:106:13)
gyp ERR! stack     at ChildProcess.emit (events.js:191:7)
gyp ERR! stack     at Process.ChildProcess._handle.onexit (internal/child_process.js:219:12)
gyp ERR! System Linux 4.13.7
gyp ERR! command "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/bin/node" "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gyp ERR! cwd /nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/node_modules/keyboard-layout
gyp ERR! node -v v6.11.5
gyp ERR! node-gyp -v v3.4.0
gyp ERR! not ok 

npm ERR! Linux 4.13.7
npm ERR! argv "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/bin/node" "/nix/store/xlinq4y3whqzhyhr13wh4hsjk1svlp71-nodejs-6.11.5/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/0q0jap5qcmls50grf0pkgfbiph6yj86s-node-sources" "--production" "rebuild"
npm ERR! node v6.11.5
npm ERR! npm  v3.10.10
npm ERR! code ELIFECYCLE
npm ERR! keyboard-layout@2.0.13 install: `node-gyp rebuild`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the keyboard-layout@2.0.13 install script 'node-gyp rebuild'.
npm ERR! Make sure you have the latest version of node.js and npm installed.
npm ERR! If you do, this is most likely a problem with the keyboard-layout package,
npm ERR! not with npm itself.
npm ERR! Tell the author that this fails on your system:
npm ERR!     node-gyp rebuild
npm ERR! You can get information on how to open an issue for this project with:
npm ERR!     npm bugs keyboard-layout
npm ERR! Or if that isn't available, you can get their info via:
npm ERR!     npm owner ls keyboard-layout
npm ERR! There is likely additional logging output above.

npm ERR! Please include the following file with any support request:
npm ERR!     /nix/store/fc87idw98yh5whv09jhawv1s53md0wzy-node-ssb-patchwork-3.8.0/lib/node_modules/ssb-patchwork/npm-debug.log
builder for ‘/nix/store/l3sx8gm5ab9162d29jdjpvsgx7abz4kf-node-ssb-patchwork-3.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/l3sx8gm5ab9162d29jdjpvsgx7abz4kf-node-ssb-patchwork-3.8.0.drv’ failed
```
And I don't know how to fix this. It looks like dependencies are not met... so how to import them?
