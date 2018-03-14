From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsemanage: fix build w/gcc7
Date: Wed, 14 Mar 2018 13:22:00 +0000
Message-ID: <36936.rc174455813@nixpkgs.nixlore.dev>
In-Reply-To: <36936.patch.591fd5ee9b4c@nixpkgs.nixlore.dev>
References: <36936@nixpkgs.nixlore.dev> <36936.patch.591fd5ee9b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36936#discussion_r174455813
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
> @@ -13,7 +13,13 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ bison flex ];
>    buildInputs = [ libsepol libselinux ustr bzip2 libaudit ];
>  
> -  NIX_CFLAGS_COMPILE = "-fstack-protector-all -std=gnu89";
> +  NIX_CFLAGS_COMPILE = [
> +    "-fstack-protector-all"

can’t we remove this? IIRC the stackprotector is now enabled by default since #12895 ?
