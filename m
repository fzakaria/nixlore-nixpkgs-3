From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall: passthru dhall prelude
Date: Sun, 25 Feb 2018 18:22:47 +0000
Message-ID: <35558.rc170461729@nixpkgs.nixlore.dev>
In-Reply-To: <35558.patch.4b7032806159@nixpkgs.nixlore.dev>
References: <35558@nixpkgs.nixlore.dev> <35558.patch.4b7032806159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35558#discussion_r170461729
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

I think you can use `runCommand` instead of `stdenv.mkDerivation`.  Besides simplifying the expression it also involves an unnecessary build-time dependence on the C compiler:

```nix
prelude = runCommand "dhall-prelude" {} ''
  mkdir $out
  cp -r ${old.src}/Prelude/* $out/
''
```
