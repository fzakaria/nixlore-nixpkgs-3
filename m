From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:53:15 +0000
Message-ID: <604293.rc5019901638@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014129348@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014129348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5019901638
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222155315.yhTwrmlLK79tAMUYTeoqOpMn0WDnTJAYN0Bp8YKbGMc@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
> +  ];
>  
>    cargoBuildFlags = [
>      "--package"
>      "pumpkin"
>    ];
> -  cargoTestFlags = [

This goes back to my main response explaining the general reasoning for the changes I made, but since those weren't present in their `flake.nix` and the package built well without, I figured this might have been necessary at some point in the past for building some previous version of this package, and didn't appear to be necessary anymore. I'd love to learn more about it if it isn't the case though, and I'd have no issue putting that back along with a few comments in order to help future committers understand the reasoning
