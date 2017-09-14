From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Thu, 14 Sep 2017 21:00:46 +0000
Message-ID: <29396.rc139010128@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.2bba92906231@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.2bba92906231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r139010128
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -236,16 +196,25 @@ stdenv.mkDerivation {
> [...]
> +
> +      # Backwards compatability for packages expecting this file, e.g. with
> +      # `$NIX_CC/nix-support/dynamic-linker`.
> +      #
> +      # TODO(@Ericson2314): Remove this after stable release and force
> +      # everyone to refer to binutils-wrapper directly.
> +      if [[ -f "$binutils/nix-support/dynamic-linker" ]]; then
> +        ln -s "$binutils/nix-support/dynamic-linker" "$out/nix-support"

@edolstra this symlink avoids the incompatibility the old version introduced.
