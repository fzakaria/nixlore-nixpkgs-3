From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:10:55 +0000
Message-ID: <80262.rc379891285@nixpkgs.nixlore.dev>
In-Reply-To: <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379891285
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/rink/default.nix b/pkgs/applications/science/misc/rink/default.nix
> @@ -10,12 +10,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>      sha256 = "0vl996y58a9b62d8sqrpfn2h8qkya7qbg5zqsmy7nxhph1vhbspj";
>    };
> -  cargoPatches = [ ./cargo-lock.patch ];
>  
> -  # Delete this on next update; see #79975 for details
> -  legacyCargoFetcher = true;
> +  # Upstreamed in https://github.com/tiffany352/rink-rs/pull/53
> +  cargoPatches = [ ./cargo-lock.patch ];

This one has been merged in https://github.com/tiffany352/rink-rs/pull/53, so we'll be able to drop this patch once the next release comes out.
