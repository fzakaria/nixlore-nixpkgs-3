From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: modernize derivation
Date: Wed, 31 Jul 2019 06:15:31 +0000
Message-ID: <65608.rc309052910@nixpkgs.nixlore.dev>
In-Reply-To: <65608.rc309014688@nixpkgs.nixlore.dev>
References: <65608@nixpkgs.nixlore.dev> <65608.rc309014688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65608#discussion_r309052910
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -1,34 +1,48 @@
> [...]
>  
> -  libPath = stdenv.lib.makeLibraryPath [stdenv.cc.cc openssl libGLU_combined qt5.qtbase zlib ]
> -          + ":" + stdenv.cc.cc + "/lib64";
> +  sourceRoot = "makemkv-oss-${version}";
> +
> +  nativeBuildInputs = [ autoPatchelfHook pkgconfig ];
> +
> +  buildInputs = [openssl qtbase libGLU_combined zlib libav];

Thanks! `libGL` was the only required dependency. We don't even need to specify it explicitly, since it is in the propagated build inputs of `qtbase`.
