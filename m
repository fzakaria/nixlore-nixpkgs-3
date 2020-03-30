From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 17:59:49 +0000
Message-ID: <83793.rc400386849@nixpkgs.nixlore.dev>
In-Reply-To: <83793.rc400385783@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev> <83793.rc400385783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#discussion_r400386849
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -31,7 +31,19 @@ self: super: let
> [...]
> -  staticAdapters = [ makeStaticLibraries propagateBuildInputs ]
> +
> +  # Force a "dev" output for static builds to avoid unwanted build-time noise in "out".
> +  # Add a "dev" output for static builds in case there are `propagatedBuildInputs`.
> +  # Do not add "dev" if it already exists.
> +  addDevOutput = stdenv: stdenv // {
> +    mkDerivation = args: stdenv.mkDerivation (args // {
> +      outputs = if stdenv?outputs then

Right, that bit got lost when I rewrote it
