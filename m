From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 02 Feb 2020 18:08:16 +0000
Message-ID: <78501.rc373864246@nixpkgs.nixlore.dev>
In-Reply-To: <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r373864246
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -14,24 +14,28 @@
> [...]
>  assert cargoVendorDir == null -> cargoSha256 != "unset";
>  assert buildType == "release" || buildType == "debug";
>  
>  let
> +
> +  cargoFetcher = if legacyCargoFetcher
> +                 then fetchcargo
> +                 else fetchCargoTarball;

While we're making some light changes in the `default.nix`, there is no change in `fetchcargo.nix` -- just a switch on which implementation to use.
