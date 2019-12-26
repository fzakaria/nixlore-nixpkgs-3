From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix missing lensfun files
Date: Thu, 26 Dec 2019 13:02:56 +0000
Message-ID: <76529.rc361451216@nixpkgs.nixlore.dev>
In-Reply-To: <76529.patch.c61ae45b08b1@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev> <76529.patch.c61ae45b08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529#discussion_r361451216
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
> @@ -37,14 +37,17 @@ stdenv.mkDerivation rec {
> [...]
>    preFixup = let
>      libPathEnvVar = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
>      libPathPrefix = "$out/lib/darktable" + stdenv.lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";
>    in ''
>      gappsWrapperArgs+=(
>        --prefix ${libPathEnvVar} ":" "${libPathPrefix}"
>      )
> +    ln -s ${lensfun}/share/lensfun $out/share

Instead of having lensefun a dependency is it possible to point darktable to the directory via an environment variable? We could then just have a wrapper around darktable setting that instead of triggering a rebuild of darktable when lensefun changes.
