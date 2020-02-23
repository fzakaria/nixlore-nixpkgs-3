From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Sun, 23 Feb 2020 16:43:13 +0000
Message-ID: <65426.rc383019745@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r383019745
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, pidgin, glib, autoreconfHook, pkgconfig, intltool }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "purple-events";
> +  version = "2017-08-25";

Why not use https://github.com/sardemff7/purple-events/releases/tag/v0.99.1 ? It's only 4 commits behind `master`: https://github.com/sardemff7/purple-events/compare/v0.99.1...master
