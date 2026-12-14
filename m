From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Mon, 14 Dec 2026 15:02:45 +0000
Message-ID: <587419.rc4915037534@nixpkgs.nixlore.dev>
In-Reply-To: <587419.rc4901111878@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.rc4901111878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4915037534
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214150245.za6WnDoxf-rOjXBPFd2pOYp2k-yaMSoEHy493Ji4V1M@z>

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -30,29 +47,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Remove tests that fails in sandbox.
> -    # It expects `sourceRoot` to be a git repository.
> -    + ''
> -      rm -rf src/lake/examples/git/
> -    '';
> +  patches = [
> +    # Darwin's stdenv uses GNU sed and the GNU coreutils
> +    ./macos-test-flags-gnu.patch

I opened https://github.com/leanprover/lean4/issues/17194, let's see what upstream says.
