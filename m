From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Sun, 24 Nov 2019 19:41:00 +0000
Message-ID: <66089.rc349942426@nixpkgs.nixlore.dev>
In-Reply-To: <66089.patch.899d38170cfe@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev> <66089.patch.899d38170cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#discussion_r349942426
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/generic.nix b/pkgs/tools/networking/v2ray/generic.nix
> @@ -0,0 +1,53 @@
> [...]
> +, ... }:
> +
> +let
> +  assetsDrv = linkFarm "v2ray-assets" (lib.mapAttrsToList (name: path: {
> +    inherit name path;
> +  }) assets);
> +
> +  core = buildGoPackage rec {

can you use [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
