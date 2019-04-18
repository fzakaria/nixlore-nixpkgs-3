From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Thu, 18 Apr 2019 10:44:41 +0000
Message-ID: <59465.rc276610547@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276325450@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276325450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r276610547
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        StateDirectory = "jellyfin";
> +        CacheDirectory = "jellyfin";
> +        ExecStart = "${pkgs.jellyfin}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "jellyfin") {

Here are the two use cases I can think of off the top of my head and how most distributions handle them:
- Media is stored under the programs data directory in which case each user wanting to access media has `jellyfish` added to their supplementary groups, and permissions set to read and write access for the group on this directory.
- Media is stored under users home directory in which case the `jellyfish` user has each user with media added to its supplementary groups.

Granted the second option doesn't handle the situation very well on multi user computers, but if either of those solutions don't fit the problem ACLs are an excellent solution.

To be clear: yes I know *every* other module has these options and so I'm happy to accept this module to do the same but I want to have people consider if the user and group options are actually necessary/will actually ever be used or if the option is added just because nix is so powerful and can easily do so. :smile:
