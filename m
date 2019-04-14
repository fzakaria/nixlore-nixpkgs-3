From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sun, 14 Apr 2019 20:51:14 +0000
Message-ID: <59368.rc275173740@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275081671@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275081671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275173740
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +with lib;
> +
> +let
> +  pkg = pkgs.tox-node;
> +  cfg = config.services.tox-node;
> +  homeDir = "/var/lib/tox-node";
> +
> +  bootstrapNodes = [

Check out my changes in my nixpkgs fork: https://github.com/adisbladis/nixpkgs/tree/tox-node (https://github.com/adisbladis/nixpkgs/commit/984461c45269a5bc52a6d777ed4dcba927b1ee38).

I noticed that the `dpkg` directory is not in `tox-node-0.0.7` yet so I had to resort to using `fetchurl` on this file separately for now.

Feel free to cherry-pick (and optionally squash) this change if you are satisfied with it.
