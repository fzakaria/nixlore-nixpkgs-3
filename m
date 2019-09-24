From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Tue, 24 Sep 2019 13:46:52 +0000
Message-ID: <69219.rc327624136@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc326912605@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc326912605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r327624136
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,60 @@
> [...]
> -  fetchFromGitHub, fetchurl,
> -  nodejs, ttfautohint-nox, otfcc,
> +{ stdenv, lib, pkgs
> +, nodejs, remarshal, ttfautohint-nox, otfcc
>  
> -  # Custom font set options.
> -  # See https://github.com/be5invis/Iosevka#build-your-own-style
> -  design ? [], upright ? [], italic ? [], oblique ? [],

Yes, please add a comment like this to the header, because it will break anyone's configuration who builds a custom Iosevka right now. Otherwise, let's get this merged ASAP, since Iosevka is broken in master anyway.
