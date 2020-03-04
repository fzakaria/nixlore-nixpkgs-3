From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Wed, 04 Mar 2020 16:10:58 +0000
Message-ID: <81211.rc387771234@nixpkgs.nixlore.dev>
In-Reply-To: <81211.patch.d4446c563d5d@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev> <81211.patch.d4446c563d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#discussion_r387771234
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -93,16 +93,18 @@ stdenv.mkDerivation ({
> [...]
>    patches = [
>      ./env_var_for_system_dir.patch
> -  ] ++ lib.optionals (stdenv.isAarch64) [
> -    (fetchpatch {
> -      url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/arm.patch";
> -      sha256 = "1vbpih23imhv5r3g21m3m541z08n9n9j1nvmqax76bmyhn7mxp32";
> -    })
> +  ] ++ lib.optionals (stdenv.isAarch64) ([

I was thinking: Does it harm if we always apply that patch? It would certainly mean we notice it earlier if it fails to apply.
