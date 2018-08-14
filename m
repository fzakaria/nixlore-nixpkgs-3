From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 04:17:27 +0000
Message-ID: <44922.rc209824279@nixpkgs.nixlore.dev>
In-Reply-To: <44922.rc209450343@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev> <44922.rc209450343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#discussion_r209824279
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
> @@ -18,32 +18,42 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-DBUILD_USERMANUAL=False"
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    "-DUSE_COLORD=OFF"
> +    "-DUSE_KWALLET=OFF"
>    ];
>  
> +  ldLibraryPathPrefix = "$out/lib/darktable" + stdenv.lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";

Fixed.
