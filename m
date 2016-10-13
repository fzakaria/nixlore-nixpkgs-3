From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Thu, 13 Oct 2016 12:39:18 +0000
Message-ID: <19496.rc83205741@nixpkgs.nixlore.dev>
In-Reply-To: <19496.patch.3ca3b145ead9@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev> <19496.patch.3ca3b145ead9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#discussion_r83205741
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -61,61 +61,70 @@ let
> [...]
> -in
> -  pkgs
> +  configOverrides = self: super:
> +    lib.optionalAttrs (bootStdenv == null)
> +      ((config.packageOverrides or (super: {})) super);
> +
> +  # The complete chain of package set builders, applied from bottom to top
> +  toFix = lib.fold lib.extends (self: {}) [

Not sure about space usage/complexity, but using `foldl` or `foldl'` would let this this from top to bottom, which seems easier to read.
