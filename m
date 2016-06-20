From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite Recurion when using haskell.lib.buildStackProject
Date: Mon, 20 Jun 2016 20:26:19 +0000
Message-ID: <16371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16371
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to follow the [stack nix guide](http://docs.haskellstack.org/en/stable/nix_integration/) and set up a simple stack and nix project I ran into the following error:
```
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘minimal-case’ at /home/kyle/repos/nix-stack-reflex/shell.nix:4:2:                                                                                                       
infinite recursion encountered, at /nix/store/mprw6f2pwk42v6gf732b8yjnmi6b3j16-nixos-16.09pre85572.20a8349/nixos/pkgs/development/haskell-modules/generic-stack-builder.nix:8:9       
```
The shell.nix file is as follows:
```
with (import <nixpkgs> { });

haskell.lib.buildStackProject {
        name = "minimal-case";
        buildInputs = [];
}
```
### Steps to reproduce

Copy the above shell.nix file into shell.nix

Run: `nix-shell shell.nix`
- System: NixOS: 16.09pre85572.20a8349 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85572.20a8349

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16371
