From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 10:17:02 +0000
Message-ID: <43523.rc202537683@nixpkgs.nixlore.dev>
In-Reply-To: <43523.rc202533644@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.rc202533644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202537683
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -14,17 +12,30 @@ stdenv.mkDerivation rec {
>      sha256 = "0ksgr9hkf09h54572p7k7b9zkfhcdb2g2d5x7ixxn028y8i3jyp3";
>    };
>  
> -  patches = [ ./openssl-1.1.patch ];
> +  patches = [./openssl-1.1.patch ./update_gtest_gmock.patch

My bad. I didn't notice these patches were made by you.
I assumed they were from upstream.
