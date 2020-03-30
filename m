From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 17:58:01 +0000
Message-ID: <83793.rc400385783@nixpkgs.nixlore.dev>
In-Reply-To: <83793.patch.7aacf5f93aec@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev> <83793.patch.7aacf5f93aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#discussion_r400385783
X-GitHub-Login: Ericson2314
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

Also, maybe *only* do this if there are propagated dependencies? We don't want this on e.g. fixed output derivations or `runCommand`!
