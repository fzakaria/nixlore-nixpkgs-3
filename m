From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Wed, 27 Jun 2018 15:03:57 +0000
Message-ID: <41420.rc198529959@nixpkgs.nixlore.dev>
In-Reply-To: <41420.rc198349629@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev> <41420.rc198349629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#discussion_r198529959
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -5,7 +5,7 @@
>  # stripLen acts as the -p parameter when applying a patch.
>  
>  { lib, fetchurl, patchutils }:
> -{ stripLen ? 0, extraPrefix ? null, excludes ? [], ... }@args:
> +{ stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], ... }@args:

@matthewbauer Yeah but it's a false positive. Cause it's a fixed-output derivation there isn't any rebuild.
