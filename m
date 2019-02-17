From: "jmgrosen" <jmgrosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 02:19:55 +0000
Message-ID: <55923.rc257485063@nixpkgs.nixlore.dev>
In-Reply-To: <55923.rc257485041@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.rc257485041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257485063
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.spotifyd;
> +  spotifydConf = pkgs.writeText "spotifyd.conf" cfg.config;
> +  spotifyd = pkgs.callPackage (import ../../../../pkgs/applications/audio/spotifyd/default.nix) { };

Oops, you're right -- I left that in from when I was testing something locally.
