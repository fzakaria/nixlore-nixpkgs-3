From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Mon, 04 May 2020 01:29:42 +0000
Message-ID: <82342.rc419186115@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc397345174@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc397345174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r419186115
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -173,36 +173,42 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
> -    done
> -
>      runHook postBuild
> +
> +    # This needs to be done after postBuild: packages like `cargo` do a pushd/popd in
> +    # the pre/postBuild-hooks that need to be taken into account before gathering
> +    # all binaries to install.
> +    bins=$(find $releaseDir \

Would it be a bad idea to append this to `postBuild` itself? Something like:

```nix
postBuild = args.postBuild or "" + ''
    bins=$(find $releaseDir \
      -maxdepth 1 \
      -type f \
      -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \))
'';
```

This way, if a package defines a `postBuild`, it executes that `postBuild` and then also executes the `find`.
