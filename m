From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: init at 6.17
Date: Sun, 31 Dec 2017 05:14:41 +0000
Message-ID: <33157.rc159133919@nixpkgs.nixlore.dev>
In-Reply-To: <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev> <33157.patch.b7fdefc8a418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157#discussion_r159133919
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/beegfs.nix b/nixos/tests/beegfs.nix
> @@ -0,0 +1,117 @@
> +import ./make-test.nix ({ pkgs, ... } :
> +
> +let
> +  connAuthFile="beegfs/auth-def.key";
> + 
> +  client = { config, pkgs, lib, ... } : {
> +    networking.firewall.enable = false;

BeeGFS module should probably configure firewall, rather than requiring users to configure or disable it. (If this is difficult to implement, it may be left for the future.)
