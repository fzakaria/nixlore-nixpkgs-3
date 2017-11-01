From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchwork: init at 3.8.0 (WIP)
Date: Wed, 01 Nov 2017 10:59:35 +0000
Message-ID: <31052.rc148232176@nixpkgs.nixlore.dev>
In-Reply-To: <31052.rc148204796@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev> <31052.rc148204796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052#discussion_r148232176
X-GitHub-Login: matthiasbeyer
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

I would love to get it to build first, then we can discuss where it should be placed. :sweat_smile:
