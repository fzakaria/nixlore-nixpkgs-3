From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Mon, 22 Apr 2019 13:10:06 +0000
Message-ID: <59465.rc277285661@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276325276@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276325276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r277285661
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

Ok, so I have finallly some time to test some stuff. As stated in the issue linked above, Emby copies plugins from the nix store, but Jellyfin doesn't have a plugins directory in its installation anymore. It seems that they have moved all "builtin" plugins to a plugin store, and download them dynamically (so no permission issues). In fact, just to be sure, a `find` of the name `plugins` in jellyfin's installation directory just returns the HTML and JS files of the plugins page.
