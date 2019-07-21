From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Sun, 21 Jul 2019 19:28:05 +0000
Message-ID: <64552.rc305632361@nixpkgs.nixlore.dev>
In-Reply-To: <64552.rc304132728@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.rc304132728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r305632361
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  postBuild = ''
> +    DESTDIR="$out" PREFIX="" make manpages
> +  '';
> +
> +  # This fixes problems with gi.require_version('Gdk', '3.0')
> +  preFixup = ''

Removed this and replaced with `wrapGAppsHook`.  AFAIK this should cover this use case?
