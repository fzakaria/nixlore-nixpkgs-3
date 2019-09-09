From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 10:15:18 +0000
Message-ID: <68327.rc322164860@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322073949@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322073949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322164860
X-GitHub-Login: aanderse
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

@mmilata or you could leave it hardcoded the way you have it now, taking advantage of `systemd` features to manage your state directory and @danieldk could make a symlink. Dealers choice :smile:

Note that currently you are using `tmpfiles.d` to provision directories that `StateDirectory` could be used to provision if you leave the data directory hardcoded to `/var/lib/*`.
