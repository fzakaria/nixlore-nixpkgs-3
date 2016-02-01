From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: faust2 won't build anymore
Date: Mon, 01 Feb 2016 16:22:03 +0000
Message-ID: <12749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12749
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few weeks ago I was able to successfully install faust2 (nixos.faust), but today it looks like its broken.  I'm on the unstable channel.
```
[bburdette@nixosthe1:~/code/faustthings/faust-2.0.a41]$ nix-env -iA nixos.faust
installing ‘faust-2.0-a41’
these derivations will be built:
  /nix/store/fwy9lfqhfq6b7kcyp26pf93b4xi12552-faust-2.0-a41.drv
building path(s) ‘/nix/store/5rsqv2c2a3nsrff1c1lgw69bcd30v6d0-faust-2.0-a41’
unpacking sources
unpacking source archive /nix/store/3zf5h1w7kxlrlh3dkwxnbyiglw4cicg7-faust-2.0.a41.tgz
source root is faust-2.0.a41
setting SOURCE_DATE_EPOCH to timestamp 1444409208 of file faust-2.0.a41/windows/template.props
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash  prefix=/nix/store/5rsqv2c2a3nsrff1c1lgw69bcd30v6d0-faust-2.0-a41 LLVM_CONFIG='/nix/store/m5b0r6lznlqmv9dzbc2vhyw1v3n8vvk5-llvm-3.7.1/bin/llvm-config' world   
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: git: command not found
make -C compiler -f Makefile.unix prefix=/nix/store/5rsqv2c2a3nsrff1c1lgw69bcd30v6d0-faust-2.0-a41
make[1]: Entering directory '/tmp/nix-build-faust-2.0-a41.drv-0/faust-2.0.a41/compiler'
g++ -g -Wall -Wuninitialized  -Wno-parentheses -I. -Iboxes -Ierrors -Ievaluate -Inormalize -Iparser -Ipropagate -Iparallelize -Isignals -Itlib -Idraw -Idraw/device -Idraw/schema -Iextended -Ipatternmatcher -Idocumentator -Iutils -I../libraries -Igenerator -Igenerator/asmjs -Igenerator/c -Igenerator/cpp -Igenerator/java -Igenerator/js -Igenerator/llvm -Igenerator/fir -Igenerator/wasm -DINSTALL_PREFIX='"/nix/store/5rsqv2c2a3nsrff1c1lgw69bcd30v6d0-faust-2.0-a41"' -O1 -fPIC -Wall -Wuninitialized -fvisibility=hidden -Wno-overloaded-virtual -Wno-parentheses -I. -Iboxes -Ierrors -Ievaluate -Inormalize -Iparser -Ipropagate -Iparallelize -Isignals -Itlib -Idraw -Idraw/device -Idraw/schema -Iextended -Ipatternmatcher -Idocumentator -Iutils -I../libraries -Igenerator -Igenerator/asmjs -Igenerator/c -Igenerator/cpp -Igenerator/java -Igenerator/js -Igenerator/llvm -Igenerator/fir -Igenerator/wasm -DINSTALL_PREFIX='"/nix/store/5rsqv2c2a3nsrff1c1lgw69bcd30v6d0-faust-2.0-a41"'  -I`'/nix/store/m5b0r6lznlqmv9dzbc2vhyw1v3n8vvk5-llvm-3.7.1/bin/llvm-config' --includedir` -I../architecture -D3.7.1 -D__STDC_LIMIT_MACROS -D__STDC_CONSTANT_MACROS    -c -o documentator/doc_sharing.o documentator/doc_sharing.cpp
<command-line>:0:1: error: macro names must be identifiers
<builtin>: recipe for target 'documentator/doc_sharing.o' failed
make[1]: *** [documentator/doc_sharing.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-faust-2.0-a41.drv-0/faust-2.0.a41/compiler'
Makefile:44: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/fwy9lfqhfq6b7kcyp26pf93b4xi12552-faust-2.0-a41.drv’ failed with exit code 2
error: build of ‘/nix/store/fwy9lfqhfq6b7kcyp26pf93b4xi12552-faust-2.0-a41.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12749
