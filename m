From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citra is broken
Date: Wed, 24 Jan 2018 02:27:20 +0000
Message-ID: <34212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34212
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The citra package is currently failing to build.
```
       return iter != table.end() ? boost::make_optional<const VFP2Matcher<V>&>(*iter) : boost::none;
              ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  compilation terminated due to -Wfatal-errors.
  make[2]: *** [externals/dynarmic/src/CMakeFiles/dynarmic.dir/build.make:111: externals/dynarmic/src/CMakeFiles/dynarmic.dir/frontend/disassembler/disassembler_arm.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:219: externals/dynarmic/src/CMakeFiles/dynarmic.dir/all] Error 2
  make: *** [Makefile:141: all] Error 2
```
usual boost breaking change?

### Steps to reproduce
`$ nix run nixpkgs.citra`

## Technical details
I tried to update the sources but fetchgit fails with
```
fatal: '9ab2117c5bac2f376f8da4a4b25e183137bcec0' is not a commit and a branch 'fetchgit' cannot be created from it
Unable to checkout 9ab2117c5bac2f376f8da4a4b25e183137bcec0 from https://github.com/philsquared/Catch.git.
builder for '/nix/store/79fnsp1sh33f3367iljbwsxfnjw3g6ca-citra-743c247.drv' failed with exit code 1
error: build of '/nix/store/79fnsp1sh33f3367iljbwsxfnjw3g6ca-citra-743c247.drv' failed
```
No idea what this means.

---

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34212
