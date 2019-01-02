From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 11:46:32 +0000
Message-ID: <53064.rc244717335@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244657479@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244657479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244717335
X-GitHub-Login: Mic92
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

From understanding this belongs in `nativeBuildInputs` as it is target independent byte-code it produces: https://wiki.osdev.org/AML
