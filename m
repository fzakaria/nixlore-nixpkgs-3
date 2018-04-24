From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 20:10:35 +0000
Message-ID: <39420.rc183863971@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc183850137@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc183850137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r183863971
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcp-wrappers/default.nix b/pkgs/os-specific/linux/tcp-wrappers/default.nix
> @@ -20,6 +20,7 @@ in stdenv.mkDerivation rec {
>    prePatch = ''
>      tar -xaf $debian
>      patches="$(cat debian/patches/series | sed 's,^,debian/patches/,') $patches"
> +    substituteInPlace Makefile --replace "AR	= ar" "AR = ${stdenv.cc.targetPrefix}ar"

I have absolutely no opinion. I will happily do whatever you all deem best.
