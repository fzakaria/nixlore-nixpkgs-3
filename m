From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add more CMake flags
Date: Mon, 11 Mar 2019 11:41:54 +0000
Message-ID: <56391.rc264194076@nixpkgs.nixlore.dev>
In-Reply-To: <56391.r212787059@nixpkgs.nixlore.dev>
References: <56391@nixpkgs.nixlore.dev> <56391.r212787059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264194076
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -17,16 +17,13 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
>    doCheck = true;
>    # preCheckHook ensures the test binaries can find libfmt.so.5
> -  preCheck = if enableShared
> -             then "export LD_LIBRARY_PATH=\"$PWD\""
> -             else "";
> +  preCheck = "export LD_LIBRARY_PATH=\"$PWD\"";

This can be replaced by `-DCMAKE_SKIP_BUILD_RPATH=OFF` in `cmakeFlags`.

Overall, `-DBUILD_SHARED_LIBS=ON` has a high potential to break packages that use `add_library` without STATIC or SHARED for internal components and `add_library(SHARED)` (or `STATIC` with something like `BUILD_STATIC_LIBS`) for final artifacts. (This is a good practice for development.) One way they are likely to break is during testing due to our current default of `-DCMAKE_SKIP_BUILD_RPATH=OFF`. If `-DBUILD_SHARED_LIBS=ON` is to be the default, `-DCMAKE_SKIP_BUILD_RPATH=OFF` should probably be removed from the default.
