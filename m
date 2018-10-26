From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: module to enable darkhttpd
Date: Fri, 26 Oct 2018 22:39:31 +0000
Message-ID: <48036.rc228682851@nixpkgs.nixlore.dev>
In-Reply-To: <48036.patch.c876affce025@nixpkgs.nixlore.dev>
References: <48036@nixpkgs.nixlore.dev> <48036.patch.c876affce025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r228682851
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -0,0 +1,77 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.darkhttpd;
> +
> +  optionsToArgs = concatStringsSep " " ([

A little bikeshedding on the naming: `optionsToArgs` would imply it taking an argument, but really it's just the value of the arguments, so I'd go for just `args` instead.
