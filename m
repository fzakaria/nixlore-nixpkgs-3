From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Wed, 03 Jan 2018 09:52:29 +0000
Message-ID: <33347.rc159388369@nixpkgs.nixlore.dev>
In-Reply-To: <33347.rc159306510@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev> <33347.rc159306510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#discussion_r159388369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -301,6 +301,7 @@
>        pykms = 282;
>        kodi = 283;
>        restya-board = 284;
> +      tt_rss = 285;

No, the user must not provide it. It will be allocated on the first use.
Static uids/gids are limited. Therefore we only allocate them, if necessary (i.e. when we have a lot of files, where we cannot change owner on startup)
