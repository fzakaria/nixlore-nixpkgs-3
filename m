From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Tue, 25 Feb 2020 01:10:29 +0000
Message-ID: <80561.rc383606525@nixpkgs.nixlore.dev>
In-Reply-To: <80561.patch.3c5c3971145b@nixpkgs.nixlore.dev>
References: <80561@nixpkgs.nixlore.dev> <80561.patch.3c5c3971145b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80561#discussion_r383606525
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,82 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.cage;
> +in {
> +  options.services.cage.enable = mkEnableOption ''

`mkEnableOption` already prefixes "Enable " to the description - it can probably just be

```suggestion
  options.services.cage.enable = mkEnableOption '"Cage Kiosk";
```
