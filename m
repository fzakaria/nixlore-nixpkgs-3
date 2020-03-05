From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Thu, 05 Mar 2020 09:57:13 +0000
Message-ID: <81211.rc388187258@nixpkgs.nixlore.dev>
In-Reply-To: <81211.rc387771234@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev> <81211.rc387771234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#discussion_r388187258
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

I couldn't find an upstream issue for that opus patch. I'd rather not include it by default then. The other patch (https://github.com/NixOS/nixpkgs/pull/81211/files#diff-b39b9a678f9ecf5d0e1581832f7bf99dR104) was merged upstream and should probably just be included at all times.
