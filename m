From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document the fact that ~/.ghc contents may interfere with GHC as installled by Nix
Date: Sun, 19 Jul 2015 12:50:45 +0000
Message-ID: <8888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8888
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Warning, haskell newbie here.)

While reading book.realworldhaskell.org, an example using Text.Regex.Posix failed for me (it's the first time I try a library that's not bundled with GHC).

I have set up my haskell environment with nix-shell, using this default.nix file (based on http://hydra.nixos.org/build/23816503/download/1/nixpkgs/manual.html#how-to-create-ad-hoc-environments-for-nix-shell):
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc7101" }:
let
  inherit (nixpkgs) pkgs;
  ghc = pkgs.haskell.packages.${compiler}.ghcWithPackages (ps: with ps; [
          regex-posix mtl  # mtl is a dependency of regex-posix?
        ]);
in
pkgs.stdenv.mkDerivation {
  name = "my-haskell-env-0";
  buildInputs = [ ghc ];
  shellHook = "eval $(egrep ^export ${ghc}/bin/ghc)";
}
```
I added mtl because of the following error message, it seems to be missing libHSmtl-*:
```
[nix-shell:~/haskell-stuff]$ ghci
GHCi, version 7.10.1: http://www.haskell.org/ghc/  :? for help
Prelude> :m +Text.Regex.Posix
Prelude Text.Regex.Posix> "my left foot" =~ "foo" :: Bool
can't load .so/.DLL for: libHSmtl-2.2.1-6HevPxzlSPX058IyhMPnF5.so (libHSmtl-2.2.1-6HevPxzlSPX058IyhMPnF5.so: cannot open shared object file: No such file or directory)
Prelude Text.Regex.Posix> 
```
Whether or not I add 'mtl' to my environment, the error message is the same.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8888
