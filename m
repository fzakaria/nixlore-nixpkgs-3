From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Mon, 04 Mar 2019 00:52:38 +0000
Message-ID: <56565.rc261898828@nixpkgs.nixlore.dev>
In-Reply-To: <56565.rc261895006@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev> <56565.rc261895006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#discussion_r261898828
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
> @@ -1,84 +1,102 @@
> -{ config, stdenv, fetchurl, rpmextract, glibc
> -, dataDir ? "/var/lib/plex" # Plex's data directory must be baked into the package due to symlinks.
> -, enablePlexPass ? config.plex.enablePlexPass or false
> +# The actual Plex package that we run is a FHS userenv of the above "raw" package.

Whoops! The two packages used to be in a single file; updated some comments :+1:
