From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 04 Feb 2020 08:45:50 +0000
Message-ID: <78967.rc374537802@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r374537802
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +  # This function builds a docker image that behaves like a nix-shell
> +  buildNixShellImage =
> +    # Use the environment of this derivation
> +    { name
> +    , drv
> +    , tag ? null
> +    # Extra packages available inside the image
> +    , extraPackages ? []

What about calling this `contents`? It seems to me it behaves like the `contents` attribute of our other docker tools.
