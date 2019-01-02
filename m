From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 06:24:34 +0000
Message-ID: <53064.rc244667485@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244664799@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244664799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244667485
X-GitHub-Login: samueldr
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

I won't right now, I don't think this PR will ever be merged as-is, see the other comment where I explain I'm ending up reworking the `edk2.setup` thing to work better and in a more generic fashion.

Though, I will on that branch.
