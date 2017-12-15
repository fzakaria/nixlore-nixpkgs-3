From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Fri, 15 Dec 2017 19:42:10 +0000
Message-ID: <32516.c352094293@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352094293
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried something like this but it didn't quite work, not sure why:
```
git clone https://github.com/input-output-hk/daedalus
cd daedalus
git checkout 0.8.0
nix-shell -p nodePackages.node2nix
node2nix
nix-build -A package
```
Without checking out the 0.8.0 tag, I got some version bound errors. WIth 0.8.0 I got the error messages shown below.

EDIT: Fixed the error tail 2017-12-17 because it was accidentally wrong.

Error tail
```

> react-polymorph@0.3.1 postinstall /nix/store/d3i3agpd09x5abvpic2l8b68d7wi8mc1-node-dependencies-daedalus-0.8.0/daedalus/node_modules/react-polymorph
> postinstall-build lib --only-as-dependency

sh: postinstall-build: command not found

npm ERR! Linux 4.9.66
npm ERR! argv "/nix/store/rk14rjqz9b2wnwvr0mz8z5ww7frdm8db-nodejs-4.8.5/bin/node" "/nix/store/rk14rjqz9b2wnwvr0mz8z5ww7frdm8db-nodejs-4.8.5/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/5ia5f7gi263xs5lb6zswpzhcabifnhxk-node-sources" "--production" "rebuild"
npm ERR! node v4.8.5
npm ERR! npm  v2.15.11
npm ERR! file sh
npm ERR! code ELIFECYCLE
npm ERR! errno ENOENT
npm ERR! syscall spawn
npm ERR! react-polymorph@0.3.1 postinstall: `postinstall-build lib --only-as-dependency`
npm ERR! spawn ENOENT
npm ERR! 
npm ERR! Failed at the react-polymorph@0.3.1 postinstall script 'postinstall-build lib --only-as-dependency'.
npm ERR! This is most likely a problem with the react-polymorph package,
npm ERR! not with npm itself.
npm ERR! Tell the author that this fails on your system:
npm ERR!     postinstall-build lib --only-as-dependency
npm ERR! You can get information on how to open an issue for this project with:
npm ERR!     npm bugs react-polymorph
npm ERR! Or if that isn't available, you can get their info via:
npm ERR! 
npm ERR!     npm owner ls react-polymorph
npm ERR! There is likely additional logging output above.

npm ERR! Please include the following file with any support request:
npm ERR!     /nix/store/d3i3agpd09x5abvpic2l8b68d7wi8mc1-node-dependencies-daedalus-0.8.0/daedalus/npm-debug.log
builder for ‘/nix/store/9zwsaszx37zp53654zgmc50nii8prki8-node-dependencies-daedalus-0.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/9zwsaszx37zp53654zgmc50nii8prki8-node-dependencies-daedalus-0.8.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
