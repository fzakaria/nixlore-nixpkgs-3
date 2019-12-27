From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix missing lensfun files
Date: Fri, 27 Dec 2019 18:49:17 +0000
Message-ID: <76529.rc361724409@nixpkgs.nixlore.dev>
In-Reply-To: <76529.rc361451216@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev> <76529.rc361451216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529#discussion_r361724409
X-GitHub-Login: paperdigits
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

I don't see this issue on Linux. I'm not sure if darktable's cmake detects the platform as macOS and tries to build everything into one bundle, as masOS expects it, but this fix sholdn't be necessary on linux.
