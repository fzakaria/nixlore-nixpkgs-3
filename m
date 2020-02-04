From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 04 Feb 2020 18:14:07 +0000
Message-ID: <78967.rc374837618@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc374538048@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc374538048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r374837618
X-GitHub-Login: infinisil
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

Hm it's not the same thing: `contents` are added to the `/` path, but `extraPackages` are things that are added to `PATH` (and other env vars) later by stdenv's setup-hook. So by using `nativeBuildInputs` all kinds of dependencies should work, though now I'm debating whether that's even needed. Maybe it's needed for `man` support or so though.
