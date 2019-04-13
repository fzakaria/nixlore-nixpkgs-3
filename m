From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 07:55:06 +0000
Message-ID: <59368.rc275108819@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275081671@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275081671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275108819
X-GitHub-Login: suhr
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

From here: https://github.com/tox-rs/tox-node/blob/master/dpkg/config.yml

>  Is it possible to pull it from the tox-node package?

It is easier to add them into the module.
