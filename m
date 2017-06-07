From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Wed, 07 Jun 2017 23:48:17 +0000
Message-ID: <26381.rc120772012@nixpkgs.nixlore.dev>
In-Reply-To: <26381.patch.e88a89ad3307@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.patch.e88a89ad3307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120772012
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
> @@ -0,0 +1,21 @@
> [...]
> +  builder: generic builder for all Erlang versions;
> +  gargs: arguments passed to the generic-builder, used mostly to customize dependencies;
> +  args: arguments merged into version-specific args, used mostly to enable/disable high-level OTP
> +    features, like ODBC or WX support;
> +
> +  Please note that "mkDerivation" defined here is the one called from R16.nix and similar files.
> +  */
> +  callErlang = drv: gargs: args: pkgs.callPackage drv (

Using `makeOverridable` for the arguments instead here would be more flexible and also makes the top-level definitions a bit nicer.

https://github.com/LnL7/nixpkgs/commit/de6ccfe987db09d0b32cb9eb6458a1a9ece89f8d
