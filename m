From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running terraform in nix-shell is too slow
Date: Sat, 27 Oct 2018 16:42:16 +0000
Message-ID: <49285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49285
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running terraform --version via nix-shell takes 4 seconds on state-of-the-art hardware (SSD) (after it has been downloaded and has run before). Can that be optimized to run about as as fast as it would when terraform would be installed as a `environment.systemPackages` entry?

### Steps to reproduce
```
nix-shell --pure  ./terraformshell.nix -I nixpkgs=./nixpkgs
warning: dumping very large path (> 256 MiB); this may run out of memory
```
terraformshell.nix:
```
let
  pkgs = import <nixpkgs> {};

  inherit (pkgs) stdenv;

in stdenv.mkDerivation rec {
  name = "terraform-environment";
  buildInputs = with pkgs; [
    nix-prefetch-git
    git
    nixops
    (terraform_0_11.withPlugins (plugins: [
      plugins.packet
      plugins.local
      plugins.aws
      plugins.dns
      plugins.rabbitmq
    ]))
 ];

 NIX_PATH = "nixpkgs=${pkgs.path}";
}
```
## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.git.c06f530 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49285
