From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 06:36:22 +0000
Message-ID: <53064.rc244668352@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244664117@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244664117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244668352
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +  hostArch = buildPackages.edk2.targetArch;
> +
> +  buildFlags = if stdenv.isAarch64 then ""
> +    else if seabios == null then ''${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}''
> +    else ''-D CSM_ENABLE -D FD_SIZE_2MB ${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}'';
>  in
>  
>  stdenv.mkDerivation (edk2.setup projectDscPath {

Yeah, GitHub may have eaten a previous reply I wrote. It worked mostly due to luck. I never cross-compiled to x86_64 from a non-x86_64 platform, making that `nasm` work. As for `iasl`, it was in the `nativeBuildInputs` from `edk2.setup` masking this issue.

For every time I push, the code has been tested to cross-compile and run for aarch64, and natively build on x86_64.
