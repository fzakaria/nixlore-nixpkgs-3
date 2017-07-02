From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 17:31:36 +0000
Message-ID: <27045.rc125188289@nixpkgs.nixlore.dev>
In-Reply-To: <27045.rc125182664@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.rc125182664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125188289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,200 @@
> [...]
> +  # Extend a derivation with checks for brokenness, license, etc.
> +  # Throw a descriptive error when the check fails; return derivaitonArg otherwise.
> +  # Note: no dependencies are checked in this step.
> +  addMetaChecks = { config, platform, meta, derivationArg, mkDerivationArg }: let
> +    attrs = mkDerivationArg; # TODO: probably get rid of passing this one
> +
> +    # See discussion at https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
> +    # for why this defaults to false, but I (@copumpkin) want to default it to true soon.

We'd have to ask @copumpkin about that.
