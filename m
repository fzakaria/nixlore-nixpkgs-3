From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 05:59:10 +0000
Message-ID: <68327.rc322073949@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r285290524@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r285290524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322073949
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +
> +let
> +  cfg = config.services.moin;
> +  pkg = pkgs.python27Packages.moinmoin;
> +  dataDir = "/var/lib/moin";

It would be nice if `dataDir` can be set. E.g. on one server I have wikis on `/srv`, because this is externally-mounted (large) storage.
