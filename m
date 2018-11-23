From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 410.78 -> 415.25
Date: Fri, 23 Nov 2018 15:31:41 +0000
Message-ID: <50861.rc235973101@nixpkgs.nixlore.dev>
In-Reply-To: <50861.rc235963803@nixpkgs.nixlore.dev>
References: <50861@nixpkgs.nixlore.dev> <50861.rc235963803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50861#discussion_r235973101
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -33,11 +33,11 @@ installPhase() {
>      # since version 391, 32bit libraries are bundled in the 32/ sub-directory
>      if [ "$i686bundled" = "1" ]; then
>          mkdir -p "$lib32/lib"
> -        cp -prd 32/*.so.* 32/tls "$lib32/lib/"

Forgot that the build script was shared, though it seems like I have to recompile the entire kernel to see if it copies over now.
