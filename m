From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:35:04 +0000
Message-ID: <25976.rc117640552@nixpkgs.nixlore.dev>
In-Reply-To: <25976.patch.c5c660604848@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev> <25976.patch.c5c660604848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#discussion_r117640552
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8653,15 +8653,19 @@ with pkgs;
> [...]
> -  libiconv = if stdenv ? cross then
> -    (if stdenv.cross.libc == "glibc" then libcCross
> -      else if stdenv.cross.libc == "libSystem" then darwin.libiconv
> -      else libiconvReal)
> -    else if stdenv.isGlibc then glibcIconv stdenv.cc.libc
> -    else if stdenv.isDarwin then darwin.libiconv
> +  # GNU libc provides libiconv so systems with glibc don't need to build
> +  # libiconv separately. Additionally, Apple forked/repackaged libiconv so we

Glibc also lets you leave out ```-liconv``` altogether leading to special cases like here:

https://github.com/NixOS/nixpkgs/blob/96d41e393da3ca27fbcc7c82b7221a5c923460c0/pkgs/tools/text/odt2txt/default.nix#L15

Perhaps we can always have ```-liconv```` added to NIX_LDFLAGS in the hostPlatform.isDarwin case? Not sure how to do that though, probably a setup hook.
