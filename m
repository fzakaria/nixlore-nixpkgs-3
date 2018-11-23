From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 410.78 -> 415.25
Date: Fri, 23 Nov 2018 14:56:26 +0000
Message-ID: <50861.rc235963803@nixpkgs.nixlore.dev>
In-Reply-To: <50861.patch.eb9d410e2249@nixpkgs.nixlore.dev>
References: <50861@nixpkgs.nixlore.dev> <50861.patch.eb9d410e2249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50861#discussion_r235963803
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -33,11 +33,11 @@ installPhase() {
>      # since version 391, 32bit libraries are bundled in the 32/ sub-directory
>      if [ "$i686bundled" = "1" ]; then
>          mkdir -p "$lib32/lib"
> -        cp -prd 32/*.so.* 32/tls "$lib32/lib/"

Is it safe to remove? The same build script is also used for `stable_390`, this change might break it.
It might make sense to have a separate script for 390 or make the copy optional, if the file is there.
