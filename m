From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Wed, 17 Apr 2019 16:19:13 +0000
Message-ID: <59465.rc276325276@nixpkgs.nixlore.dev>
In-Reply-To: <59465.patch.eb8dac2fcd80@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.patch.eb8dac2fcd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r276325276
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +      serviceConfig = rec {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "jellyfin";
> +        CacheDirectory = "jellyfin";
> +        ExecStart = "${pkgs.jellyfin}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

Why does `emby` need to call `chmod` on the plugins folder in the `preStart` script but `jellyfish` does not?
