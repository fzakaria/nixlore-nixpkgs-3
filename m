From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb (on nixos): reduce closure size by 99.99% (and a bit)
Date: Fri, 11 Aug 2017 14:09:13 +0000
Message-ID: <28127.rc132694067@nixpkgs.nixlore.dev>
In-Reply-To: <28127.rc132687982@nixpkgs.nixlore.dev>
References: <28127@nixpkgs.nixlore.dev> <28127.rc132687982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28127#discussion_r132694067
X-GitHub-Login: joachifm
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

No strong opinion on it. Conceptually I think multiple-outputs is cleaner but not sure if there are any practical benefits in this case.

Is it possible to deploy `collectd` without the data? If so, that'd be a good case for moving the data to a separate output.  Another thing to consider is that without hardlinking optimization you'd waste quite a bit of space if both the data-only and the full collectd paths end up being referenced by a gc root.
