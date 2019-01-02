From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:34:03 +0000
Message-ID: <53064.rc244664799@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244664799
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -58,15 +62,22 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
> [...]
> +
> +    # Configures for cross-compiling
> +    export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.targetPlatform.config}-
> +    export EDK2_HOST_ARCH=${hostArch}
> +
> +    build \
> +      -n $NIX_BUILD_CORES \
> +      ${buildFlags} \

Can you use [`escapeShellArgs`](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L326) to make this an array instead?
