From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.textIcu does not build on OS X
Date: Tue, 07 May 2013 19:55:08 +0000
Message-ID: <508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my OS X 10.7 environment, it is not possible to build haskellPackages.textIcu.

```
$ uname -a
Darwin Aristids-MacBook-Air.local 11.4.2 Darwin Kernel Version 11.4.2: Thu Aug 23 16:25:48 PDT 2012; root:xnu-1699.32.7~1/RELEASE_X86_64 x86_64
```

The relevant part of the builder output is:

```
building
Building text-icu-0.6.3.5...
Preprocessing library text-icu-0.6.3.5...
dyld: Library not loaded: libicui18n.51.dylib
  Referenced from: /private/var/folders/qp/1tnxqqmn4mq2ry8vqkl6qg4h0000gn/T/nix-build-haskell-text-icu-ghc7.4.2-0.6.3.5.drv-0/text-icu-0.6.3.5/dist/build/Data/Text/ICU/Break_hsc_make
  Reason: image not found
running dist/build/Data/Text/ICU/Break_hsc_make failed (exit code 5)
command was: dist/build/Data/Text/ICU/Break_hsc_make  >dist/build/Data/Text/ICU/Break.hs
builder for `/nix/store/i4fjgqbwcfh7x4y36bh20j9if2sra8gb-haskell-text-icu-ghc7.4.2-0.6.3.5.drv' failed with exit code 1
error: build of `/nix/store/i4fjgqbwcfh7x4y36bh20j9if2sra8gb-haskell-text-icu-ghc7.4.2-0.6.3.5.drv' failed
```

This issue has been affecting me for quite a while, and @peti tried helping me with it before. I have simply lived with using outdated packages. It also seems like textIcu never worked, but broke my install simply because a newer version of a package I use started depending on it.

I would be grateful to know if anybody else using OS X can reproduce the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508
