From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option fails if configuration has trace output
Date: Wed, 28 Aug 2019 22:29:34 +0000
Message-ID: <67659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67659
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro script (run with `nix-shell -A success` or `-A fail`):
```nix
let
#pinning
  pkgs' = import <nixpkgs> {};
  pkgs = import (pkgs'.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "33b67761be99c21b151b9a3b8c5c8bd6398671a9";
    sha256 = "1i3yxywwivcj4ls7pyvy696m44g9xww7khx71vpm2igj4i9b7xq1";
    }) {};

#get command
  nixos-option = pkgs.substituteAll {
    name = "nixos-option.sh";
    isExecutable = true;
    src = <nixpkgs/nixos/modules/installer/tools/nixos-option.sh>;
    };

#repro
  configuration = fail: pkgs.writeText "configuration.nix" ''
    {pkgs, lib, ...}: let fail = ${if fail then "true" else "false"}; in {
      #the trace needs to come from somewhere that's not the examined attribute for some reason?
      imports = [ ({...}: if fail then (lib.traceVal {}) else {}) ]; 
      boot.loader.grub.devices = [ "nodev" ];
      fileSystems."/" = {};
      }
    '';
  test = fail: ''
    ${nixos-option} -I nixos-config=${configuration fail} boot.loader.grub.devices --verbose
    exit
    '';
in {
  fail = pkgs.mkShell {
    shellHook = test true;
    };
  success = pkgs.mkShell {
    shellHook = test false;
    };  
  }


```
The solution is probably to do something saner than merge all the output streams in `evalNix`?
The error seems to originate via the trace line getting substituted into the end of the header in `generateAccessors`, resulting in things like
```bash
header='let
  nixos = import <nixpkgs/nixos> {};
  nixpkgs = import <nixpkgs> {};
in with nixpkgs.lib;

trace: { } let option = nixos.options."boot"."loader"."grub"."devices"; config = nixos.config."boot"."loader"."grub"."devices"; in
'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67659
