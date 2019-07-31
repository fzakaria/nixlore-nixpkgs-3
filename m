From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: modernize derivation
Date: Wed, 31 Jul 2019 02:14:56 +0000
Message-ID: <65608.rc309014688@nixpkgs.nixlore.dev>
In-Reply-To: <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
References: <65608@nixpkgs.nixlore.dev> <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65608#discussion_r309014688
X-GitHub-Login: peterhoeg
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

1. Spaces inside ```[ ]```
2. ```libGLU_combined``` has been deprecated in favour of ```libGL``` and ```libGLU``` individually
