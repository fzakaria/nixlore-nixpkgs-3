From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:03:03 +0000
Message-ID: <45682.rc213922549@nixpkgs.nixlore.dev>
In-Reply-To: <45682.rc213851644@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.rc213851644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213922549
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,22 +1,35 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig git ];
> +
> +  buildInputs = [ lcms2 tinyxml ] ++ optional stdenv.isDarwin boost;
> +
> +  CXXFLAGS = "-Wno-error=unused-function -Wno-error=deprecated-declarations";
>  
> -  cmakeFlags = lib.optional stdenv.isDarwin "-DOCIO_USE_BOOST_PTR=ON";
> +  # External libyamlcpp 0.6.* not compatible: https://github.com/imageworks/OpenColorIO/issues/517

Done
