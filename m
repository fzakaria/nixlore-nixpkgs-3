From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 04:17:19 +0000
Message-ID: <44922.rc209824265@nixpkgs.nixlore.dev>
In-Reply-To: <44922.rc209450374@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev> <44922.rc209450374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#discussion_r209824265
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
> @@ -18,32 +18,42 @@ stdenv.mkDerivation rec {
> [...]
>    # darktable changed its rpath handling in commit
>    # 83c70b876af6484506901e6b381304ae0d073d3c and as a result the
>    # binaries can't find libdarktable.so, so change LD_LIBRARY_PATH in
>    # the wrappers:
>    preFixup = ''
>      gappsWrapperArgs+=(
> -      --prefix LD_LIBRARY_PATH ":" "$out/lib/darktable:${ocl-icd}/lib"
> +      --prefix LD_LIBRARY_PATH ":" "${ldLibraryPathPrefix}"

Fixed.
