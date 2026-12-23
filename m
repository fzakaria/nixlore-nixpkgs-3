From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 23 Dec 2026 12:11:13 +0000
Message-ID: <547171.rc5032283300@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc5017843628@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc5017843628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r5032283300
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-secrets/failure-recovery/config/cow-good.nix b/nixos/tests/nixos-secrets/failure-recovery/config/cow-good.nix
> @@ -0,0 +1,18 @@
> +{ lib, ... }:
> +{
> +  secrets.store.derived = {
> +    dependencies = [ "greeting" ];
> +    files.cow-greeting = { };
> +    generate =
> +      { pkgs, ... }:
> +      pkgs.writeShellScript "gen-derived" ''

Yeah, I think I was using `writeShellApplication` for these early on, but I got a bit annoyed by it pulling a bunch of haskell stuff to build shellcheck and whatnot. It might be a good idea to switch back to it though.
