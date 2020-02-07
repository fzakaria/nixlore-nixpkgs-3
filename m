From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Fri, 07 Feb 2020 09:02:11 +0000
Message-ID: <78967.rc376279919@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc374538048@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc374538048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r376279919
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

IIUC, this is to allow a user to add extra tooling in its container. I think, in other images, this use case is covered by the `contents` attribute, even if it is less convenient than what you are doing (because enviroment variables are not set). In order to have a coherent `dockerTools` API, I would prefer to expose the `dockerTools.buildLayeredImage` `contents` and `env` attributes: if the user needs extra tooling, it would be still possible to add packages with contents and set some environment variables with `env`. WDYT?
