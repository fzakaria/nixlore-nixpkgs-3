From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: init at 1.4.7
Date: Wed, 22 Jun 2016 02:42:58 +0000
Message-ID: <16353.c227628440@nixpkgs.nixlore.dev>
In-Reply-To: <16353@nixpkgs.nixlore.dev>
References: <16353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16353#issuecomment-227628440
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error on Darwin:

```
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
installing
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-go1.6-go-ethereum-1.4.7.drv-0/go /private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-go1.6-go-ethereum-1.4.7.drv-0
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-go1.6-go-ethereum-1.4.7.drv-0
post-installation fixup
patching script interpreter paths in /nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/build/env.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/sh  "
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/build/flags.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/sh  "
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/build/test-global-coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/bash "
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/crypto/secp256k1/libsecp256k1/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/sh  "
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/tests/files/ansible/test-files/create-docker-images.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/bash -x "
/nix/store/rfp5w6wbmif8a843jnyams2rbz9n72mw-go1.6-go-ethereum-1.4.7/share/go/src/github.com/ethereum/go-ethereum/tests/files/ansible/test-files/testrunner.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8ph1cmfy27yhvcifbdqm04g3dxbgswbs-bash-4.3-p42/bin/bash  "
stripping (with flags -S) in /nix/store/7azzslw69jz9064qisy4dn25g2ln7fjp-go1.6-go-ethereum-1.4.7-bin/bin 
patching script interpreter paths in /nix/store/7azzslw69jz9064qisy4dn25g2ln7fjp-go1.6-go-ethereum-1.4.7-bin
cycle detected in the references of ‘/nix/store/7azzslw69jz9064qisy4dn25g2ln7fjp-go1.6-go-ethereum-1.4.7-bin’
error: build of ‘/nix/store/bap58b6xhbvsvmdpc1n1czz4zn0zfyp4-go1.6-go-ethereum-1.4.7.drv’ failed
```
