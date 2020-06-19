From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 12:42:55 +0000
Message-ID: <85613.rc442817856@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc436543489@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc436543489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442817856
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +          extraGroups = [ config.services.rtorrent.group ];
> +          description = "rutorrent Daemon user";
> +          isSystemUser = true;
> +        };
> +
> +        "${config.services.rtorrent.user}" = {
> +          extraGroups = [ "rutorrent" ];
> +        };

Yes, that would be better.
