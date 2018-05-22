From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang can't be used to cross-build packages.
Date: Tue, 22 May 2018 18:12:54 +0000
Message-ID: <40934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40934
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems that clang can't be used to cross-build packages, at least not in the way Nixpkgs documentation would suggest.

### Steps to reproduce
Consider this test:
```nix
with import ./default.nix {crossSystem = (import ./lib).systems.examples.aarch64-multiplatform;};
let testdrv = { callPackage
              , stdenv
              }: stdenv.mkDerivation
    {
        name = "cross-test";
        version = "0.1";
        unpackPhase = "true";
        buildPhase = ''
            echo 'int main() { return 0; }' > main.c
            echo ${stdenv.cc}
            $CC -o cctest main.c
            '';
        installPhase = ''
            mkdir $out
            cp cctest $out
        '';
    };
in { gcc-cross-test   = callPackage testdrv {};
     clang-cross-test = callPackage testdrv {stdenv = clangStdenv;};
   }
```
When running `nix-build -E "(import ./cross-test.nix).gcc-cross-test`, eventually a cross-compiling GCC/binutils and aarch64 libc is built. However, `nix-build -E "(import ./cross-test.nix).clang-cross-test` seems to try (and fail, see https://github.com/NixOS/nixpkgs/issues/40602) to build clang itself for aarch64 (`clang-5.0.1-aarch64-unknown-linux-gnu` with current master). From what I understand Clang itself is always a cross compiler. I suppose I was expecting Nix to build a cc-wrapper for Clang that just adds the appropriate flags (`-target <triple>`, etc.). Using `clangMultilibStdenv` seems to yield the same results.

I see that @Ericson2314 has done some work over in https://github.com/NixOS/nixpkgs/issues/36867, but it's unclear what machinery presently exists in master, to what degree that machinery works, and where current efforts are being applied. There's a chance I'm totally misunderstanding this, too; I've only recently attempted cross compiling things with Nix. It seems there's some cross-compiling magic somewhere in the GCC bootsrapping/stdenv that causes `crossSystem = ...` to do the right thing. Does similar (hopefully much simpler!) machinery simply need to be built for clang?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40934
