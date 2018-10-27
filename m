From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sat, 27 Oct 2018 13:14:00 +0000
Message-ID: <47684.rc228712629@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc228699469@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc228699469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228712629
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
> [...]
> +       */
> +      nixosTesting =
> +        (import ../../nixos/lib/testing.nix {
> +          inherit (pkgs.stdenv.hostPlatform) system;
> +          inherit pkgs;
> +          extraConfigurations = [(
> +            { lib, ... }: {
> +              config.nixpkgs.pkgs = lib.mkDefault pkgs;

@aszlig I have found a solution for the overlay problem in #49256.

This function does not introduce import impurities (`NIX_PATH`); it should actually make it easier to avoid accidental import impurities because it calls the NixOS files with the right arguments that avoid impure defaults.
