From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sat, 27 Oct 2018 03:11:20 +0000
Message-ID: <47684.rc228699469@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228699469
X-GitHub-Login: aszlig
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

This is a bit tricky here, because the default in the `nixpkgs` NixOS module is:

https://github.com/NixOS/nixpkgs/blob/591ba7335bae245733777c1c4eeedb4d34ef57af/nixos/modules/misc/nixpkgs.nix#L68-L70

Setting this to `pkgs` here has the effect that overlays and config now no longer work and test machines will be built with whatever overlays were set *outside* of their machine definition.

I'd say this not only leads to surprising behavior when overlays are no longer working but also could lead to tests failing because you have some pretty weird override somewhere in your `~/.config/nixpkgs/overlays.nix` when going the impure import route (which is the default right now).
