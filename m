From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 08:47:31 +0000
Message-ID: <85613.rc436543489@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436543489
X-GitHub-Login: szlend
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

I guess this is needed if you manage the filesystem with ruTorrent? So rtorrent still has access to it?

Hm, personally I would run ruTorrent and rtorrent as the same user because otherwise it's gonna create an owner mess on the filesystem. Though I wonder if that would be a good default for NixOS too.
