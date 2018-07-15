From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 09:31:31 +0000
Message-ID: <43523.rc202536748@nixpkgs.nixlore.dev>
In-Reply-To: <43523.rc202533644@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.rc202533644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202536748
X-GitHub-Login: Enzime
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

If this is a patch I made for Nixpkgs, where should I host it?
