From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Wed, 18 Dec 2024 00:47:22 +0000
Message-ID: <363124.rc1889430937@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1889430937
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241218004722.QYg32HgGcl2sslzMwNKVTRMSEJPEyB2xarDjqtEBxOE@z>

> diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +  buildInputs = [ oniguruma ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  cmakeFlags = [ (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true) ];
> +  meta = with lib; {

Still need to get rid of with lib; here
