From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:15:07 +0000
Message-ID: <53064.rc244663862@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244657479@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244657479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244663862
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -50,13 +66,17 @@ edk2 = stdenv.mkDerivation {
> [...]
>      setup = projectDscPath: attrs: {
> -      buildInputs = [ pythonEnv ] ++
> -        stdenv.lib.optionals (attrs ? buildInputs) attrs.buildInputs;
> +      buildInputs = stdenv.lib.optionals (attrs ? buildInputs) attrs.buildInputs;
> +      nativeBuildInputs = [ buildPythonEnv ] ++
> +        stdenv.lib.optionals (attrs ? nativeBuildInputs) attrs.nativeBuildInputs;
> +
> +      depsBuildBuild = [ buildPackages.iasl ];

Well, Is ISL used at build time or at run time? I would think it would be used by the built edk2, so at run time, but maybe it is just used to build some standard library thing so used at build time?
