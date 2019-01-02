From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 03:42:21 +0000
Message-ID: <53064.rc244659172@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244657479@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244657479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244659172
X-GitHub-Login: samueldr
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

Let's start slowly. What's the difference between `buildPackages.buildPackages.iasl` and `buildPackages.iasl`? Maybe it's related to the whole target/build/host platforms which I still don't grok entirely.

`iasl` here is a specialized compiler. It is an ACPI compiler.

I'm not even sure why I have put this into `depsBuildBuild` instead of `nativeBuildInputs`. Re-reading `depsBuildBuild`'s description I am still unsure why it would be used. But re-reading `nativeBuildInputs` I'm thinking it should have been `nativeBuildInputs`.

~~(I'll update this soon with cleanups, once done I'll re-ask you to take a look.)~~

Updated with cleanups. I think the build inputs are now coherent?
