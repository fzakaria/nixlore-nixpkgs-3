From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Wed, 05 Jul 2017 22:57:30 +0000
Message-ID: <27045.rc125777420@nixpkgs.nixlore.dev>
In-Reply-To: <27045.rc125753217@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.rc125753217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125777420
X-GitHub-Login: Ericson2314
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

Fair. but that one is the odd one out. I'll probably end generalizing that, rather than renaming it, because it's not possible to enumerate every conceivable compatible platform.
