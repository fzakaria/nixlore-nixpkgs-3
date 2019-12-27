From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix missing lensfun files
Date: Fri, 27 Dec 2019 18:40:43 +0000
Message-ID: <76529.rc361722956@nixpkgs.nixlore.dev>
In-Reply-To: <76529.rc361451216@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev> <76529.rc361451216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529#discussion_r361722956
X-GitHub-Login: jtojnar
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

Indeed, on Linux, the correct system path should be hopefully tried: https://github.com/lensfun/lensfun/blob/b58ac41f0f62000acdf6e73e0b5ef7c9af72efef/libs/lensfun/database.cpp#L93-L117

Maybe patching it to use `Load` on macOS too would be enough.
