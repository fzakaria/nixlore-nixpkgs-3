From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 23 Feb 2020 21:21:14 +0000
Message-ID: <80262.rc383039488@nixpkgs.nixlore.dev>
In-Reply-To: <80262.rc382880486@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.rc382880486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r383039488
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -114,24 +114,47 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
> +  '' + (args.postUnpack or "");
> +
> +  # After unpacking and applying patches, check that the Cargo.lock matches our
> +  # src package. Note that we do this after the patchPhase, because the
> +  # patchPhase may create the Cargo.lock if upstream has not shipped one.
> +  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
> +    (
> +      cd $NIX_BUILD_TOP

`$cargoDepsCopy` specifies a relative path, not absolute.  I've removed the cd by setting them like this now:

```shell
cargoDepsLockfile=$NIX_BUILD_TOP/$cargoDepsCopy/Cargo.lock
srcLockfile=$NIX_BUILD_TOP/$sourceRoot/Cargo.lock
```
The latter variable could be `./Cargo.lock`, but I think it's nicer for the error msg and debugging if it prints where it actually is.
