From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 23:38:53 +0000
Message-ID: <80262.rc379944118@nixpkgs.nixlore.dev>
In-Reply-To: <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379944118
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -114,24 +114,39 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
> +  # patchPhase may create the Cargo.lock if upstream has not shipped one.
> +  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
> +    (
> +      cd ..
> +
> +      # Use a glob to avoid a dependency on the name of the unpacked source dir.
> +      cargoDepsLockfile=$cargoDepsCopy/Cargo.lock
> +      srcLockfile=$(ls */Cargo.lock | grep -v $cargoDepsLockfile)

LMK if there's a better way to do this, but this removes the implicit dependency on having come out of `fetchFromGitHub` and having a `src` directory that is exactly named "source".  E.g., it allows us to delete things like this:

```nix
  # N.B. The cargo vendor consistency checker searches in "source" for lockfile
  cargoDepsHook = ''
    ln -s wishbone-tool source
  '';
```
