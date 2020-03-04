From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Wed, 04 Mar 2020 17:08:59 +0000
Message-ID: <81211.rc387808751@nixpkgs.nixlore.dev>
In-Reply-To: <81211.rc387771234@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev> <81211.rc387771234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#discussion_r387808751
X-GitHub-Login: samueldr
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

It shouldn't [h]arm in most cases, but I haven't reviewed the opus patch to know exactly what it does.

And you're right, I would think it's preferable to unconditionally patch, if the patch has issues on other platforms, it means it's not upstreamable as-is, and we probably shouldn't include patches that are not upstreamable.
