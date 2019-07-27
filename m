From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:51:50 +0000
Message-ID: <65283.rc307980827@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962964@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980827
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.programs.x2goserver;
> +in {
> +  options.programs.x2goserver.enable = mkEnableOption "x2goserver";

I have added some configuration possibilities (debuglevel and nx-agent options), and the config templates should make it easy to add any others if the need arises.
All that stuff goes in `/var/lib/x2go/conf` filled with the default configs, and the files containing the configured settings that are exposed in this module are linked on top.
