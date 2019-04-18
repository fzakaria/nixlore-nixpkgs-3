From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Thu, 18 Apr 2019 07:42:35 +0000
Message-ID: <59465.rc276549627@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276325276@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276325276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r276549627
X-GitHub-Login: minijackson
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

From quick glance at the Jellyfin source file that caused #46959, it doesn't seem to me that Jellyfin copies plugins from the nix store to the data dir, so we shouldn't have that problem anymore. But I'll have to do more testing before I'm sure of that
