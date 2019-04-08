From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't be used to cross-build packages.
Date: Mon, 08 Apr 2019 18:32:01 +0000
Message-ID: <40934.c480951164@nixpkgs.nixlore.dev>
In-Reply-To: <40934@nixpkgs.nixlore.dev>
References: <40934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40934#issuecomment-480951164
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This example works:
```
with import ./default.nix {
  crossSystem = (import ./lib).systems.examples.aarch64-multiplatform-musl // { useLLVM = true; };
};
let testdrv = { callPackage
              , stdenv
              }: stdenv.mkDerivation
    {
        name = "cross-test";
        version = "0.1";
        unpackPhase = "true";
        buildPhase = ''
            echo '#include <stdio.h>' >> main.c
            echo 'int main() { printf("llvm aarch64 build\n"); return 0; }' >> main.c
            echo ${stdenv.cc}
            $CC -o cctest main.c
        '';
        installPhase = ''
            mkdir $out
            cp cctest $out
            ${stdenv.hostPlatform.emulator buildPackages} $out/cctest
        '';
    };
in { clang-cross-test = callPackage testdrv {}; }
```
In addition, instead of ```clangStdenv```, you can use ```overrideCC stdenv buildPackages.llvmPackages_8.lldClang```, but note this does not support c++ currently. Also this will only use clang for that one derivation.
