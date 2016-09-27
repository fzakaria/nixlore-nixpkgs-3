From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: enable the darwin platform
Date: Tue, 27 Sep 2016 03:23:53 +0000
Message-ID: <18990.rc80614618@nixpkgs.nixlore.dev>
In-Reply-To: <18990.rc80598353@nixpkgs.nixlore.dev>
References: <18990@nixpkgs.nixlore.dev> <18990.rc80598353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18990#discussion_r80614618
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
>      description = "Open Source Continuous File Synchronization";
>      license = stdenv.lib.licenses.mpl20;
>      maintainers = with stdenv.lib.maintainers; [ pshendry joko peterhoeg ];
> -    platforms = with stdenv.lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd;
> +    platforms = with stdenv.lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd ++ darwin;

There are binaries upstream for Solaris, so I'm guessing it would work on Illumos and thus fall under `platforms.unix`. Nice catch.
