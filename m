From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Wed, 05 Jul 2017 22:04:08 +0000
Message-ID: <27045.rc125768948@nixpkgs.nixlore.dev>
In-Reply-To: <27045.rc125753217@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.rc125753217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125768948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,200 @@
> +let
> +  lib = import ./default.nix;
> +in rec {
> +
> +  # Extend a derivation with checks for brokenness, license, etc.
> +  # Throw a descriptive error when the check fails; return derivaitonArg otherwise.
> +  # Note: no dependencies are checked in this step.
> +  addMetaChecks = { config, platform, meta, derivationArg, mkDerivationArg }: let

I looked at it from the other side &ndash; called it `platform` because of being matched to `meta.platforms`, but I don't have any strong opinion about it.
