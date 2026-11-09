From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-chain: 0-unstable-2025-03-25 -> 0.0.15, fix build
Date: Mon, 09 Nov 2026 19:05:13 +0000
Message-ID: <585644.rc4516774215@nixpkgs.nixlore.dev>
In-Reply-To: <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev> <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644#discussion_r4516774215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109190513.9kJMqyBWh8CYFoFDOKRLIzOhtuhyxT25HLrE8VKAEdM@z>

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -3,27 +3,28 @@
> [...]
>    git,
> +  bash,
>    nix-update-script,
> -  stdenv, # for meta.broken
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
