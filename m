From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Sat, 26 Dec 2020 23:19:14 +0000
Message-ID: <42762.rc549041613@nixpkgs.nixlore.dev>
In-Reply-To: <42762.patch.d77abebf891f@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev> <42762.patch.d77abebf891f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#discussion_r549041613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/orage.nix b/pkgs/desktops/xfce/applications/orage.nix
> @@ -13,8 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0qlhvnl2m33vfxqlbkic2nmfpwyd4mq230jzhs48cg78392amy9w";
>    };
>  
> +  patches = [
> +    # Fix build with libical 3.0
> +    (fetchpatch {
> +      name = "fix-libical3.patch";
> +      url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/libical3.patch?h=packages/orage&id=7b1b06c42dda034d538977b9f3550b28e370057f;

Maybe switch to https://salsa.debian.org/xfce-team/apps/orage/-/raw/265e058a2656eb64beb98d4509dd1d3a1e9992e7/debian/patches/02_libical3.patch
