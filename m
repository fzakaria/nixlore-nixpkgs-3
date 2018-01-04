From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Thu, 04 Jan 2018 07:56:54 +0000
Message-ID: <33347.rc159595382@nixpkgs.nixlore.dev>
In-Reply-To: <33347.rc159306510@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev> <33347.rc159306510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#discussion_r159595382
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -301,6 +301,7 @@
>        pykms = 282;
>        kodi = 283;
>        restya-board = 284;
> +      tt_rss = 285;

If it is an issue that each webapp defines and uses its own uid, we could add a generic `phpfpm` uid which can be used by all webapps using php-fpm. Similarly, as `uwsgi` uid. But of course it's best if each webapp is "isolated" with its own uid.
