From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg-turbo: 1.5.3 -> 2.0.1
Date: Fri, 23 Nov 2018 14:43:49 +0000
Message-ID: <50249.rc235960567@nixpkgs.nixlore.dev>
In-Reply-To: <50249.patch.dd69374a63a9@nixpkgs.nixlore.dev>
References: <50249@nixpkgs.nixlore.dev> <50249.patch.dd69374a63a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50249#discussion_r235960567
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -1,27 +1,35 @@
> [...]
> +  nativeBuildInputs = [ cmake nasm ];
>  
> -  enableParallelBuilding = true;
> +  preConfigure = ''
> +    cmakeFlagsArray+=(
> +      "-DCMAKE_INSTALL_BINDIR=$bin/bin"
> +      "-DWITH_JPEG8=1"
> +      "-DWITH_JPEG9=1"

We weren't been using `--with-jpegN` up to now.  This changes soname from `libjpeg.so.62` to `libjpeg.so.8`.  I expect it will be safer for us to drop these two lines.
> ...backward-incompatible with libjpeg v6b
