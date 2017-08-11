From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb (on nixos): reduce closure size by 99.99% (and a bit)
Date: Fri, 11 Aug 2017 13:46:58 +0000
Message-ID: <28127.rc132689037@nixpkgs.nixlore.dev>
In-Reply-To: <28127.rc132687982@nixpkgs.nixlore.dev>
References: <28127@nixpkgs.nixlore.dev> <28127.rc132687982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28127#discussion_r132689037
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
> @@ -68,7 +68,7 @@ let
>  
>      collectd = [{
>        enabled = false;
> -      typesdb = "${pkgs.collectd}/share/collectd/types.db";
> +      typesdb = "${cfg.collectdPackage}/share/collectd/types.db";

Good point, I'll do that. There is really only one collectd package anyway.
