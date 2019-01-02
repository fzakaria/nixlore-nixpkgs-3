From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:31:23 +0000
Message-ID: <53064.rc244664689@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244664689
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -58,15 +62,22 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
> [...]
> -      build -n $NIX_BUILD_CORES -D CSM_ENABLE -D FD_SIZE_2MB ${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}
> -    '';
> +  buildPhase = ''
> +    # This is required, even though it is set in target.txt in edk2/default.nix.
> +    export EDK2_TOOLCHAIN=GCC49
> +
> +    # Configures for cross-compiling
> +    export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.targetPlatform.config}-

Should be
```nix
''
export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.hostPlatform.config}-
''
```
or even more concisely:
```nix
''
export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.cc.targetPrefix}
''
```
