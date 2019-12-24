From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Tue, 24 Dec 2019 01:39:26 +0000
Message-ID: <73767.rc361040885@nixpkgs.nixlore.dev>
In-Reply-To: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r361040885
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.geoipupdate = {
> +      description = "Maxmind GeoIP updater";
> +      after = [ "networking.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      startAt = "weekly";

`RandomizedDelaySec` for the timer might be useful to avoid DDoSing the Maxmind servers. The original service uses 1 hour.
