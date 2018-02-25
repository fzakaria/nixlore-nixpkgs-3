From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall: passthru dhall prelude
Date: Sun, 25 Feb 2018 19:22:06 +0000
Message-ID: <35558.rc170463665@nixpkgs.nixlore.dev>
In-Reply-To: <35558.rc170461729@nixpkgs.nixlore.dev>
References: <35558@nixpkgs.nixlore.dev> <35558.rc170461729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35558#discussion_r170463665
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/default.nix b/pkgs/development/interpreters/dhall/default.nix
> @@ -0,0 +1,18 @@
> +{ haskell, haskellPackages, stdenv }:
> +
> +let
> +  static = haskell.lib.justStaticExecutables haskellPackages.dhall;
> +
> +in static.overrideAttrs (old: {
> +  passthru = old.passthru or {} // {
> +    prelude = stdenv.mkDerivation {

In that case you can use `stdenvNoCC` instead of `stdenv`, which at least removes the build-time dependency on the C compiler
