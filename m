From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lean4: 4.35.0 -> 4.36.0, unify with `leanPackages.lean4`
Date: Sat, 12 Dec 2026 23:01:02 +0000
Message-ID: <587419.rc4901110936@nixpkgs.nixlore.dev>
In-Reply-To: <587419.patch.8849c25c08d9@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.patch.8849c25c08d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4901110936
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212230102.emJ5xYfF2_xNYzNzCqV1j5Khjdzivmn0oUdWglsogig@z>

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -30,29 +47,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    # Darwin's stdenv uses GNU sed and the GNU coreutils
> +    ./macos-test-flags-gnu.patch
>  
> -  preConfigure = ''
> -    patchShebangs stage0/src/bin/ src/bin/
> +    # Don't export `libcadical.a`'s symbols in Lean's shared libraries
> +    ./cadical-no-reexport.patch

Can we upstream this or link an issue/PR where they refused this patch?
