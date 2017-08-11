From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb (on nixos): reduce closure size by 99.99% (and a bit)
Date: Fri, 11 Aug 2017 13:41:58 +0000
Message-ID: <28127.rc132687982@nixpkgs.nixlore.dev>
In-Reply-To: <28127.patch.211593fe4909@nixpkgs.nixlore.dev>
References: <28127@nixpkgs.nixlore.dev> <28127.patch.211593fe4909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28127#discussion_r132687982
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

Is there a use-case for *not* using the data-only variant? If not, maybe just do that, at least for the initial version.
