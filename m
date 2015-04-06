From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Mon, 06 Apr 2015 17:49:24 +0000
Message-ID: <6794.c90171449@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-90171449
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this break modules that accept arguments with default values?

My `configuration.nix` starts with:

``` nix
{ config, pkgs, lib 
, rg_path ? "/root/src/rg"
, ... }:

let
  rgpkg = import "${rg_path}/default.nix" {}; 
in
```

After this PR was merged (I think it was this one, but I could be wrong), I get this error with `nixos-rebuild dry-build`:

```
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at "/nixdev/nixpkgs/nixos/modules/system/activation/top-level.nix":228:5:
(...)
while evaluating the attribute ‘value’ at "/nixdev/nixpkgs/lib/types.nix":119:38:
while evaluating the attribute ‘_module.args."${name}"’ at "/nixdev/nixpkgs/lib/attrsets.nix":135:44:
attribute ‘_module.args.rg_path’ missing, at "/nixdev/nixpkgs/lib/modules.nix":138:17
```
