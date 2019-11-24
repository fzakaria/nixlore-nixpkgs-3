From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sun, 24 Nov 2019 01:01:54 +0000
Message-ID: <73959.rc349897851@nixpkgs.nixlore.dev>
In-Reply-To: <73959.rc349870563@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.rc349870563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r349897851
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -42,75 +141,133 @@ in
> [...]
> 
> -    systemd.services.awstats-update = mkIf (cfg.updateAt != null) {
> -      description = "awstats log collector";
> -      script = "exec '${package.bin}/bin/awstats' -update -config=awstats.conf";
> -      startAt = cfg.updateAt;
> -    };
> +    # update awstats
> +    systemd.services = mkIf (cfg.updateAt != null) (mapAttrs' (name: opts:

Yes, the only reason this needs to run as root is for reading the logs.
