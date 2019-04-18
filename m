From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Thu, 18 Apr 2019 10:17:19 +0000
Message-ID: <59465.rc276602926@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324807@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r276602926
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "jellyfin") {
> +      jellyfin = {
> +        group = cfg.group;
> +        uid = config.ids.uids.jellyfin;

I also assumed that was true until recently. See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L128 for an explanation.
