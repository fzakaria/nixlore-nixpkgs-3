From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extra arguments in `configuration.nix` with default values no longer work
Date: Wed, 08 Apr 2015 16:49:57 +0000
Message-ID: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #6794 was merged, my NixOS configuration started to fail with the following error:

```
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at "/nixdev/nixpkgs/nixos/modules/system/activation/top-level.nix":228:5:
(...)
while evaluating the attribute ‘value’ at "/nixdev/nixpkgs/lib/types.nix":119:38:
while evaluating the attribute ‘_module.args."${name}"’ at "/nixdev/nixpkgs/lib/attrsets.nix":135:44:
attribute ‘_module.args.rg_path’ missing, at "/nixdev/nixpkgs/lib/modules.nix":138:17
```

My `configuration.nix` has the following contents:

``` haskell
{ config, pkgs, lib 
, rg_path ? "/root/src/rg"
, ... }:

let
  rgpkg = import "${rg_path}/default.nix" {}; 
in
(...)
  environment.systemPackages = with pkgs; [
    (...)
    rgpkg
  ];
```

I'm guessing it's some issue related to arguments with default values not being handled correctly after the `lib/modules.nix` refactoring?

cc @nbp @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7272
