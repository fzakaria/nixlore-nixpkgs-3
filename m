From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generic-stack-builder crashes with infinite recursion
Date: Wed, 07 Jun 2017 08:21:59 +0000
Message-ID: <26441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26441
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried the generic stack builder `haskell.lib.buildStackProject` but it crashes

### Steps to reproduce
```
❯stack new haskell-test
❯echo << EOF
{ pkgs ? (import <nixpkgs> {})}:
with pkgs;
haskell.lib.buildStackProject {
  name = "haskell-test";
  buildInputs = [];
} EOF > default.nix

❯ nix-build           
error: infinite recursion encountered, at /nix/store/39mxghirb766z1969z185a7c889vzbyv-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/pkgs/development/haskell-modules/generic-stack-builder.nix:8:9
(use ‘--show-trace’ to show detailed location information)

```
## Technical details

* System:
  ```
    LSB Version:	1.4
    Distributor ID:	Arch
    Description:	Arch Linux
    Release:	rolling
    Codename:	n/a
    ```
* Nix version: (run `nix-env --version`)
    ```
    nix-env (Nix) 1.11.9
    ```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  ```
  "17.09pre108299.ec9a23332f"
  ```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26441
