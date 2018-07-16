From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Mon, 16 Jul 2018 22:00:05 +0000
Message-ID: <43498.rc202838480@nixpkgs.nixlore.dev>
In-Reply-To: <43498.patch.4633af7049f8@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev> <43498.patch.4633af7049f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#discussion_r202838480
X-GitHub-Login: matthewbauer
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

Can we leave this out and just merge #43538 first?
