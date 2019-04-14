From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sun, 14 Apr 2019 19:12:38 +0000
Message-ID: <59368.rc275169984@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275081671@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275081671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275169984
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

I don't think we would need IFD at all. 
I'll hack a POC of what I have in mind :)
