From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: 2.0 -> 2.1
Date: Tue, 05 Feb 2019 06:37:49 +0000
Message-ID: <55249.rc253746987@nixpkgs.nixlore.dev>
In-Reply-To: <55249.rc253731668@nixpkgs.nixlore.dev>
References: <55249@nixpkgs.nixlore.dev> <55249.rc253731668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55249#discussion_r253746987
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -1,24 +1,30 @@
> -{ stdenv, fetchFromGitHub, makeWrapper, xdg_utils, file, coreutils }:
> +
> +{ stdenv, fetchFromGitHub, makeWrapper,
> +  bashInteractive, xdg_utils, file, coreutils, w3m, xdotool,
> +  imageDisplaySupport ? true

I'm not sure if w3m/xdotool depends on X, and if it does, then installing fff on a headless machine would pull in X, which doesn't really make sense for a text based file manager.
