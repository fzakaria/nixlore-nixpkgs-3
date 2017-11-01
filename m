From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchwork: init at 3.8.0 (WIP)
Date: Wed, 01 Nov 2017 08:36:11 +0000
Message-ID: <31052.rc148204796@nixpkgs.nixlore.dev>
In-Reply-To: <31052.patch.c0e3b18fe51e@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev> <31052.patch.c0e3b18fe51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052#discussion_r148204796
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/patchwork/default.nix b/pkgs/applications/networking/patchwork/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +let
> +  nodePackages = import ./composition.nix {
> +    inherit pkgs system nodejs;
> +  };
> +
> +  xorg = pkgs.xorg;
> +in
> +nodePackages.package.override (oldAttrs: {

I don't think it's necessary to place all of this into its own file, for overriding purposes https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default-v6.nix can be used.
After that it should be enough to add an alias to `all-packages.nix`.
