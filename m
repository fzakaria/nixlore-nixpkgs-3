From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:36:37 +0000
Message-ID: <25976.rc117640587@nixpkgs.nixlore.dev>
In-Reply-To: <25976.patch.c5c660604848@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev> <25976.patch.c5c660604848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#discussion_r117640587
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8653,15 +8653,19 @@ with pkgs;
> [...]
> +  # just in case you want it regardless of platform.
> +  libiconv =
> +    if hostPlatform.libc == "glibc"
> +      then glibcIconv (if hostPlatform != buildPlatform
> +                       then libcCross
> +                       else stdenv.cc.libc)
> +    else if hostPlatform.isDarwin
> +      then darwin.libiconv

I guess this check has been here for a while but if you want to do mass changes to Nixpkgs, it might be useful to get rid of the ``` ++ stdenv.lib.optional stdenv.isDarwin libiconv``` since this logic should handle it correctly. I can make a PR for it if that makes sense to you. Here's a list of some:

https://github.com/NixOS/nixpkgs/search?utf8=✓&q=stdenv.isdarwin+libiconv&type=
