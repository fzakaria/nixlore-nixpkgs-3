From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundry: 1.8.6 -> 1.11.0
Date: Thu, 24 Dec 2026 21:21:36 +0000
Message-ID: <590855.rc5050277611@nixpkgs.nixlore.dev>
In-Reply-To: <590855.patch.322139445d60@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev> <590855.patch.322139445d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855#discussion_r5050277611
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224212136.VCYH0wgCeHn-p2M8qVhaHl9ihFrpWznDfhBYiu0Tq7c@z>

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -9,26 +9,31 @@
> [...]
> +  rustPackages_1_100,
>    sqlite,
>    versionCheckHook,
>    zstd,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {

Hey actually since today `master` has rustc 1.100.1 so you don't need this anymore
