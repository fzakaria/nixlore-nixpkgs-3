From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-fortran: remove references to gcc-wrapper from runtime closure
Date: Thu, 10 Dec 2026 17:47:12 +0000
Message-ID: <600310.rc4876627461@nixpkgs.nixlore.dev>
In-Reply-To: <600310.patch.d3419ee0eacd@nixpkgs.nixlore.dev>
References: <600310@nixpkgs.nixlore.dev> <600310.patch.d3419ee0eacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600310#discussion_r4876627461
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174712.iNQY4uuNAeQ8flmbSe9Bu5fIq454SNba7I5nQ6iEZN8@z>

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>    strictDeps = true;
>  
>    patches = [
> -    ./reproducible-build.patch
> +    ./clear-buildtime-info.patch

Nit: I'd put that as part of the 1st & only commit.
