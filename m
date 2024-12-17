From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Tue, 17 Dec 2024 10:55:22 +0000
Message-ID: <363124.rc1888316007@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.ecf6d4452ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1888316007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241217105522.vLPyqdU_0EG0xyeanX42nfJQfSHPdgzN_0IBG3Hag6w@z>

> diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ oniguruma ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DUSE_INSTALLED_ONIGURUMA=ON"

```suggestion
    (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true)
```
