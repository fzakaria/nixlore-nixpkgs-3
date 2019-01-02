From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:26:04 +0000
Message-ID: <53064.rc244664397@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244664310@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244664310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244664397
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -50,13 +66,14 @@ edk2 = stdenv.mkDerivation {
> [...]
>    };
>  
>    passthru = {
> +    inherit targetArch hostArch;
>      setup = projectDscPath: attrs: {
> -      buildInputs = [ pythonEnv ] ++
> -        stdenv.lib.optionals (attrs ? buildInputs) attrs.buildInputs;
> +      buildInputs = [] ++ attrs.buildInputs or [];

In fact, you can just git rid of the `buildInputs` filtering below and this. But you could also leave everything as is for consistency with `nativeBuildInputs`. So whatever is fine :)
