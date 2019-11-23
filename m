From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sat, 23 Nov 2019 12:08:01 +0000
Message-ID: <73959.rc349870107@nixpkgs.nixlore.dev>
In-Reply-To: <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r349870107
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -42,75 +141,133 @@ in
> [...]
> -      script = "exec '${package.bin}/bin/awstats' -update -config=awstats.conf";
> -      startAt = cfg.updateAt;
> -    };
> +    # update awstats
> +    systemd.services = mkIf (cfg.updateAt != null) (mapAttrs' (name: opts:
> +      nameValuePair "awstats-${name}-update" {
> +        description = "update awstats for ${name}";
> +        script = if opts.type == "mail" then

`if...else` -> `optionalString`
