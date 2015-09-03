From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonegg: does not build with gcc49
Date: Thu, 03 Sep 2015 08:52:10 +0000
Message-ID: <9624.c137381580@nixpkgs.nixlore.dev>
In-Reply-To: <9624@nixpkgs.nixlore.dev>
References: <9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9624#issuecomment-137381580
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes... i get 

```
~/d/n/nixpkgs ❯❯❯ nix-build -A dragonegg --option extra-binary-caches https://hydra.nixos.org -K
these derivations will be built:
  /nix/store/m35j648q0mbcmv5376by01klfq96w9sh-dragonegg-3.6.2.drv
building path(s) ‘/nix/store/x955jq2d5451s1j9kz7kvy8vhwdm487f-dragonegg-3.6.2’
unpacking sources
unpacking source archive /nix/store/3gkzlfrvwh8cyb59hvr6ll2q0k4ldhjf-dragonegg-3.6.2.src.tar.xz
source root is dragonegg-3.6.2.src
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash    
Compiling utils/TargetInfo.cpp
Linking TargetInfo
Compiling Aliasing.cpp
/tmp/nix-build-dragonegg-3.6.2.drv-0/dragonegg-3.6.2.src/src/Aliasing.cpp: In function 'llvm::MDNode* describeAliasSet(tree)':
/tmp/nix-build-dragonegg-3.6.2.drv-0/dragonegg-3.6.2.src/src/Aliasing.cpp:140:16: error: 'class llvm::MDNode' has no member named 'replaceAllUsesWith'
       LeafTag->replaceAllUsesWith(getTBAARoot());
                ^
Makefile:140: recipe for target 'Aliasing.o' failed
make: *** [Aliasing.o] Error 1
note: keeping build directory ‘/tmp/nix-build-dragonegg-3.6.2.drv-0’
builder for ‘/nix/store/m35j648q0mbcmv5376by01klfq96w9sh-dragonegg-3.6.2.drv’ failed with exit code 2
error: build of ‘/nix/store/m35j648q0mbcmv5376by01klfq96w9sh-dragonegg-3.6.2.drv’ failed
```
