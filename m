From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:14:44 +0000
Message-ID: <80262.rc379891496@nixpkgs.nixlore.dev>
In-Reply-To: <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379891496
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -114,24 +114,33 @@ stdenv.mkDerivation (filteredArgs // {
> [...]
> +
> +        exit 1
> +      fi
> +    )
>    '' + ''
>      unset cargoDepsCopy
> -  '' + (args.postUnpack or "");
> +  '';

There are ~20 Rust applications that need this before they can use the newer fetcher.  They're working just fine on the old fetcher for the moment, since they were never validating anything (the old validate flag defaulted to false and only a few packages had opted in).  

Of course, it's debatable how valuable validation is when *we* are the ones providing the Cargo.lock in the first place, but this mainly serves to keep the branching/conditionals in the code limited.
