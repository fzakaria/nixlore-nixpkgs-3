From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix CUDA detection by linking against the driver stub
Date: Wed, 16 Dec 2026 19:49:35 +0000
Message-ID: <603291.rc4952192907@nixpkgs.nixlore.dev>
In-Reply-To: <603291.patch.f9a3bcda45f1@nixpkgs.nixlore.dev>
References: <603291@nixpkgs.nixlore.dev> <603291.patch.f9a3bcda45f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603291#discussion_r4952192907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194935._VjKNyAf8EvQZVbnYcT9C5ZfxguXgu9QtChdo4kr-ng@z>

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -261,6 +264,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>        # Create an mpi.pc symlink for scalapack
>        ln -s $dev/lib/pkgconfig/ompi.pc $dev/lib/pkgconfig/mpi.pc
> +    ''
> +    + lib.optionalString cudaSupport ''
> +      # Configure can silently disable CUDA even with --with-cuda.

Nit: The comment can come outside Bash, and not trigger rebuilds just in case we might want to rephrase it. This comment in general is not very informative. Something like this would be a bit more helpful:

```suggestion
    # Verify that cuda support is actually enabled (requires all cuda 
    # related `./configure` flags above):
    + lib.optionalString cudaSupport ''
```
