From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 22:22:14 +0000
Message-ID: <72038.rc339317988@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339317988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cmakeFlags = [ "-DBUILD_TESTING=OFF" "-DLIBMINC_DIR=${libminc}/lib/" ];
> +
> +  # no cmake 'install' target
> +  installPhase = ''
> +    mkdir -p $out/lib $out/include
> +    cp ../src/*.h $out/include
> +    cp src/*.a src/*.so $out/lib

```suggestion
    cp src/*.a src/*.so $out/lib
    
    runHook postInstall
```
