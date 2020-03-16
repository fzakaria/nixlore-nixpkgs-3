From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Mon, 16 Mar 2020 16:15:13 +0000
Message-ID: <82342.rc393142843@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.6b23cfe6894a@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.6b23cfe6894a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r393142843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -173,29 +173,31 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
>      )
> 
> -    # rename the output dir to a architecture independent one
> -    mapfile -t targets < <(find "$NIX_BUILD_TOP" -type d | grep '${releaseDir}$')
> -    for target in "''${targets[@]}"; do
> -      rm -rf "$target/../../${buildType}"
> -      ln -srf "$target" "$target/../../"
> -    done

Why was moving this block necessary?
