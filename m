From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix missing lensfun files
Date: Fri, 27 Dec 2019 18:12:45 +0000
Message-ID: <76529.rc361718126@nixpkgs.nixlore.dev>
In-Reply-To: <76529.rc361451216@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev> <76529.rc361451216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529#discussion_r361718126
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

Oh.  Interesting.  I had not looked in there.  I am on macOS so it might be that the only problem is that the lensfun `Load` function is not actually being tried first if `__APPLE__` is defined https://github.com/darktable-org/darktable/blob/d9d279a1e1b38baaab07981dfa6bc87fe16238cf/src/iop/lens.cc#L1246-L1249
