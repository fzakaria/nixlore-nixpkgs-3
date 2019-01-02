From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 06:00:40 +0000
Message-ID: <53064.rc244666028@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244664557@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244664557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244666028
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -50,13 +66,14 @@ edk2 = stdenv.mkDerivation {
> [...]
>  
>    passthru = {
> +    inherit targetArch hostArch;
>      setup = projectDscPath: attrs: {
> -      buildInputs = [ pythonEnv ] ++
> -        stdenv.lib.optionals (attrs ? buildInputs) attrs.buildInputs;
> +      buildInputs = [] ++ attrs.buildInputs or [];
> +      nativeBuildInputs = [ buildPythonEnv buildPackages.iasl ] ++ attrs.nativeBuildInputs or [];

Actually, it's even more complex because the package using the edk should always live in a different bootstrapping phase (hence my suggestion above that OVMF should use `buildPackages.edk2`). This means that this `setup` really ought to be defined elsewhere so that anything used here can come from the phase of things using edk, rather than the phase providing edk. Otherwise all the splicing stuff / manual `buildPackages` / `targetPackages` will make no sense.

What I just wrote probably in general makes no sense :). But it is exactly analogous how stdenv provided tools from the previous stage and lives in the same stage as things that use it, rather than being defined in the previous stage with the tools, and being used in the next stage. `setup` is a wrapper around `stdenv.mkDerivation`, so just as stdenv use `buildPackages.gcc`, so should `setup` use `buildPackages.edk2`. But then it makes little sense to put as a passthru on `edk2` since then we spuriously reference `edk` to get `setup` which just uses `buildPackages.edk` + all the splicing issues I referenced above.
