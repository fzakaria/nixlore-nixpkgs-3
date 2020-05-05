From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 19:51:40 +0000
Message-ID: <66856.rc420366256@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc420297118@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc420297118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420366256
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -10,39 +10,37 @@ stdenv.mkDerivation {
> [...]
>      "--enable-pkgconfig"
>      "--enable-cmdlib"
>    ] ++ stdenv.lib.optional enable_dmeventd " --enable-dmeventd"
>    ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "ac_cv_func_malloc_0_nonnull=yes"
>      "ac_cv_func_realloc_0_nonnull=yes"
> +  ] ++
> +  stdenv.lib.optionals (udev != null) [

done.
