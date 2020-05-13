From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Wed, 13 May 2020 00:02:22 +0000
Message-ID: <82342.rc424100703@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc397345174@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc397345174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r424100703
X-GitHub-Login: Ma27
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

I reverted this change again. This would break packages like `uutils-coreutils` with custom `build`/`installPhase` where you'd have to set `postBuild = ""` otherwise.
