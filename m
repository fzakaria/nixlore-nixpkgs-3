From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Thu, 13 Oct 2016 15:15:17 +0000
Message-ID: <19496.rc83240478@nixpkgs.nixlore.dev>
In-Reply-To: <19496.rc83205741@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev> <19496.rc83205741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#discussion_r83240478
X-GitHub-Login: Ericson2314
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

Good point. There could be some constant factor cost in the extra flip needed for extends, but nothing to worry about without benchmarks.
