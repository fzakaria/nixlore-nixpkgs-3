From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Thu, 18 Apr 2019 07:46:36 +0000
Message-ID: <59465.rc276550750@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324964@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r276550750
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        group = cfg.group;
> +        uid = config.ids.uids.jellyfin;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "jellyfin") {
> +      jellyfin = {
> +        gid = config.ids.gids.jellyfin;

See [above](https://github.com/NixOS/nixpkgs/pull/59465/files#r276550679)
