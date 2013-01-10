From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell Platform fails to install on Mac OS X (thinks it's Linux)
Date: Thu, 10 Jan 2013 04:43:24 +0000
Message-ID: <255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tim@Tims-MacBook-Air:~/src/nixos/nixbox% uname -a
Darwin Tims-MacBook-Air.local 12.2.1 Darwin Kernel Version 12.2.1: Thu Oct 18 16:32:48 PDT 2012; root:xnu-2050.20.9~2/RELEASE_X86_64 x86_64
tim@Tims-MacBook-Air:~/src/nixos/nixbox% nix-env --version                                                            nix-env (Nix) 1.3
tim@Tims-MacBook-Air:~/src/nixos/nixbox% nix-env -iA --show-trace nixpkgs.haskellPackages.haskellPlatform
installing `haskell-haskell-platform-ghc7.4.2-2012.4.0.0'
error: while evaluating the builtin function`derivationStrict':while instantiating the derivation named `haskell-haskell-platform-ghc7.4.2-2012.4.0.0' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/build-support/cabal/default.nix:36:13':
while evaluating the derivation attribute `propagatedBuildNativeInputs' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/stdenv/generic/default.nix:69:15':
while evaluating the builtin function `getAttr':
while evaluating the builtin function`derivationStrict':while instantiating the derivation named `haskell-GLUT-ghc7.4.2-2.1.2.1' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/build-support/cabal/default.nix:36:13':while evaluating the derivation attribute `propagatedBuildNativeInputs' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/stdenv/generic/default.nix:69:15':
while evaluating the builtin function `getAttr':
while evaluating the builtin function`derivationStrict':while instantiating the derivation named `haskell-OpenGL-ghc7.4.2-2.2.3.1' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/build-support/cabal/default.nix:36:13':while evaluating the derivation attribute `propagatedBuildNativeInputs' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/stdenv/generic/default.nix:69:15':
while evaluating the builtin function `getAttr':
while evaluating the builtin function`derivationStrict':while instantiating the derivation named `mesa-8.0.4' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/development/libraries/mesa/default.nix:13:3':while evaluating the derivation attribute `buildNativeInputs' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/stdenv/generic/default.nix:67:15':
while evaluating the builtin function `getAttr':
while evaluating the builtin function`derivationStrict':while instantiating the derivation named `libdrm-2.4.33' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/development/libraries/libdrm/default.nix:4:3':while evaluating the derivation attribute `buildNativeInputs' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/stdenv/generic/default.nix:67:15':
while evaluating the attribute `udev173' at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/top-level/all-packages.nix:6335:3':while evaluating the function at `/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/lib/customisation.nix:98:35':while evaluating the function at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/lib/customisation.nix:59:24':while evaluating the builtin function `isAttrs':
while evaluating the function at`/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/os-specific/linux/udev/173.nix:1:1':
assertion failed at `/nix/store/f6c29w9bh7jq5i000fcbb3mdna73g0zc-nixpkgs-1.0pre23258_fdf11fd/nixpkgs/pkgs/os-specific/linux/udev/173.nix:4:1'
tim@Tims-MacBook-Air:~/src/nixos/nixbox%

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255
