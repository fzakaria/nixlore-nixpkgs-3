From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Sun, 13 Dec 2026 17:17:06 +0000
Message-ID: <587419.rc4905237106@nixpkgs.nixlore.dev>
In-Reply-To: <587419.rc4901110936@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.rc4901110936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4905237106
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171706.gujTZnRLP0suJBX_Lgj3vE9e1_bWYao2jzgSvSk26LY@z>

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

I opened https://github.com/leanprover/lean4/issues/17177, let's see what upstream says.
