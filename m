From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vtk,medfile}: fix for hdf5 2.x
Date: Wed, 23 Dec 2026 23:03:36 +0000
Message-ID: <605656.rc5039680987@nixpkgs.nixlore.dev>
In-Reply-To: <605656.patch.4ace71d17a84@nixpkgs.nixlore.dev>
References: <605656@nixpkgs.nixlore.dev> <605656.patch.4ace71d17a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605656#discussion_r5039680987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223230336.SBV_azkVCxBfwEiedIWVwR9QMyPnZAPHbdvRGKi-soE@z>

> diff --git a/pkgs/by-name/me/medfile/package.nix b/pkgs/by-name/me/medfile/package.nix
> @@ -29,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +  postPatch = ''
> +    # Upstream version check expects 1.14.x and breaks on 2.x even in compatibility mode despite working perfectly.
> +    substituteInPlace config/cmake_files/medMacros.cmake \
> +      --replace-fail 'IF (NOT HDF_VERSION_MAJOR_REF EQUAL 1 OR NOT HDF_VERSION_MINOR_REF EQUAL 14 OR NOT HDF_VERSION_RELEASE_REF GREATER_EQUAL 0)' 'IF (FALSE)'
> +  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
```
