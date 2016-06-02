From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod-5.5.0.0 does not build with unstable
Date: Thu, 02 Jun 2016 10:40:35 +0000
Message-ID: <15922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15922
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ghc-mod-5.5.0.0` fails to build on unstable NixOS:
```
# nixos-rebuild switch
[...]
setting SOURCE_DATE_EPOCH to timestamp 1453233483 of file ghc-mod-5.5.0.0/Setup.hs
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-ghc-mod-5.5.0.0.drv-0/package.conf.d -j8 -threaded
[1 of 5] Compiling NotCPP.Utils     ( NotCPP/Utils.hs, /tmp/nix-build-ghc-mod-5.5.0.0.drv-0/NotCPP/Utils.o )

NotCPP/Utils.hs:27:12: error:
    • The constructor ‘VarI’ should have 3 arguments, but has been given 4
    • In the pattern: VarI n _ _ _
      In an equation for ‘infoToExp’:
          infoToExp (VarI n _ _ _) = Just (VarE n)
builder for ‘/nix/store/z8cdrrbkvk64c5jz8fx9y6m91nc245dw-ghc-mod-5.5.0.0.drv’ failed with exit code 1
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre84660.e05dd52 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre84660.e05dd52"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15922
