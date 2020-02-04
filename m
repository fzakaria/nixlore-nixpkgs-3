From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 04 Feb 2020 08:46:22 +0000
Message-ID: <78967.rc374538048@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r374538048
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +    # Extra bash commands to execute when the image is ran
> +    , extraInit ? ""
> +    }:
> +    # Remove once https://github.com/NixOS/nixpkgs/pull/77952 is merged
> +    let
> +
> +      finalDrv = drv.overrideAttrs (old: {
> +        nativeBuildInputs = old.nativeBuildInputs or [] ++ extraPackages;

Why not just adding `extraPackages` in the contents list?
