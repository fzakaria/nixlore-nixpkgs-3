From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:24:45 +0000
Message-ID: <73149.rc344481125@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344481125
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/rasdaemon.nix b/nixos/modules/hardware/rasdaemon.nix
> @@ -0,0 +1,26 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +{
> +  options = {
> +    hardware.rasdaemon = {
> +      enable = mkOption {

```suggestion
      enable = mkEnableOption "RAS logging daemon"
```

Get's rid of all of the boilerplate below :)
