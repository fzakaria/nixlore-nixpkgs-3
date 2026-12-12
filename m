From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Sat, 12 Dec 2026 23:01:17 +0000
Message-ID: <587419.rc4901111878@nixpkgs.nixlore.dev>
In-Reply-To: <587419.patch.913d6bc80470@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.patch.913d6bc80470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4901111878
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212230117.XFzESqhoU8DgwYvOXAENjuqF20jQBMc46hVdo6pR60E@z>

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

Can we upstream this or link an issue/PR where they refused this patch?
