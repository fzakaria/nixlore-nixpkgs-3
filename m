From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix missing lensfun files
Date: Thu, 26 Dec 2019 18:08:10 +0000
Message-ID: <76529.rc361505701@nixpkgs.nixlore.dev>
In-Reply-To: <76529.rc361451216@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev> <76529.rc361451216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529#discussion_r361505701
X-GitHub-Login: hamishmack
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

It would be nice to avoid rebuilds, but:

* It does not seem like there is an env variable to use (based on [this](https://lensfun.github.io/manual/latest/dbsearch.html))
* `lensfun` is [already one of the `buildInputs` of `darktable`](https://github.com/NixOS/nixpkgs/blob/c61ae45b08b1b21735daae2eb7b0bcb7e5f0a3da/pkgs/applications/graphics/darktable/default.nix#L20-L21) (so it already triggers a rebuild)
