From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Fri, 27 Mar 2020 15:06:36 +0000
Message-ID: <83174.rc399332623@nixpkgs.nixlore.dev>
In-Reply-To: <83174.rc399306053@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev> <83174.rc399306053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#discussion_r399332623
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,26 +1,50 @@
> -{ stdenv, fetchFromGitHub, which, withFont ? "" }:
> +{ lib, stdenv, fetchFromGitHub
> +, which, fonts ? []
> +, patchFontDrvs ? [], patchFlags ? [ "mono" "windows" "complete" "careful" ], fontforge ? null }:

`fonts` has the same purpose of `withFont` but `patchFontDrvs` is meant for patching the fonts through packages provided through Nix, i.e. `pkgs.anonymousPro`. 

The reason the PR is a draft is also because of this, I'm not sure how packages that reference other dependencies should be treated.
