From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: fix output and cmake
Date: Mon, 06 Jan 2020 19:12:09 +0000
Message-ID: <76937.rc363438510@nixpkgs.nixlore.dev>
In-Reply-To: <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
References: <76937@nixpkgs.nixlore.dev> <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76937#discussion_r363438510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -12,14 +12,21 @@ stdenv.mkDerivation rec {
> [...]
> -    cp libprecice.so libprecice.so.1.6.1 $out/lib/
> +  patches = [
> +    ./0001-Fix-the-install-target-dirs-to-use-the-CMAKE-flags.patch
> +  ];
> +  enableParallelBuilding = true;
> +  postInstall = ''
> +      substituteInPlace "$out"/lib/cmake/precice/preciceTargets.cmake \
> +      --replace 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include;' 'INTERFACE_INCLUDE_DIRECTORIES "'$out/include';'

Why is this not done in the patch? Does the [other PR](https://github.com/precice/precice/pull/577) fix that?
