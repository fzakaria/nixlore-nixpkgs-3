From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Fri, 21 Feb 2020 22:39:17 +0000
Message-ID: <80262.rc382839916@nixpkgs.nixlore.dev>
In-Reply-To: <80262.rc381748390@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.rc381748390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r382839916
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -114,24 +114,48 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
> +  '' + (args.postUnpack or "");
> +
> +  # After unpacking and applying patches, check that the Cargo.lock matches our
> +  # src package. Note that we do this after the patchPhase, because the
> +  # patchPhase may create the Cargo.lock if upstream has not shipped one.
> +  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
> +    (
> +      cd ..

Aha, tricky, thanks for the catch!  Indeed, you'll always be in $sourceRoot thanks to https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1288-L1290.  That means the `Cargo.lock` file from our `src` attribute will always be at `./Cargo.lock` (I think).

The other one is the fixed-output derivation from the cargo vendor's Cargo.lock, which I *think* should always be at `$NIX_BUILD_TOP`.  Since we are using the full `$sourceRoot/Cargo.lock` env var, even if we're nested down several levels we're OK if this check just goes to the topdir.
