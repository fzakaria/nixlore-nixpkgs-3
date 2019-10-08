From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `In Nix shell but reExecL is False` with `ghc865`
Date: Tue, 08 Oct 2019 20:38:19 +0000
Message-ID: <70787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70787
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I cannot issue a Stack installation on GHC 8.6.5 unless I use a very specific combination of sources.

# Behavior

The following can be run with `nix-shell shell.nix` to reproduce.

## GHC 8.6.5 from NixOS 19.09
### shell.nix
```
let
  pkgSource = "https://github.com/NixOS/nixpkgs-channels/archive/nixos-19.09.tar.gz";
  pkgTarball = fetchTarball pkgSource;
  pkgs = import pkgTarball { };
  ghc = pkgs.haskell.compiler.ghc865;
in pkgs.haskell.lib.buildStackProject {
  inherit ghc;
  name = "myenv";
  buildInputs = with pkgs; [ ];
  shellHook = ''
    stack install
  '';
}
```
### output
```
Control.Exception.Safe.throwString called with:

In Nix shell but reExecL is False
Called from:
  throwString (src/Stack/Runners.hs:120:18 in stack-2.1.3.1-GHGpcpKsf2g5iHEETw8PnQ:Stack.Runners)
```
## GHC 8.6.5 from NUR, with NixOS 19.09 otherwise
### shell.nix
```
let
  pkgSource = "https://github.com/NixOS/nixpkgs-channels/archive/nixos-19.09.tar.gz";
  pkgTarball = fetchTarball pkgSource;
  pkgs = import pkgTarball { };
  nur =
    import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
      inherit pkgs;
    };
  ghc = nur.repos.mpickering.ghc.ghc865;
in pkgs.haskell.lib.buildStackProject {
  inherit ghc;
  name = "myenv";
  buildInputs = with pkgs; [ ];
  shellHook = ''
    stack install
  '';
}
```
## GHC 8.6.5 from NUR, with NixOS 19.03 otherwise
### shell.nix
```
let
  pkgSource = "https://github.com/NixOS/nixpkgs-channels/archive/nixos-19.03.tar.gz";
  pkgTarball = fetchTarball pkgSource;
  pkgs = import pkgTarball { };
  nur =
    import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
      inherit pkgs;
    };
  ghc = nur.repos.mpickering.ghc.ghc865;
in pkgs.haskell.lib.buildStackProject {
  inherit ghc;
  name = "myenv";
  buildInputs = with pkgs; [ ];
  shellHook = ''
    stack install
  '';
}
```
### output
```
<a successful build>
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70787
