From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: init at 6.17
Date: Sun, 31 Dec 2017 06:14:35 +0000
Message-ID: <33157.rc159134244@nixpkgs.nixlore.dev>
In-Reply-To: <33157.rc159133919@nixpkgs.nixlore.dev>
References: <33157@nixpkgs.nixlore.dev> <33157.rc159133919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33157#discussion_r159134244
X-GitHub-Login: markuskowa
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

It is possible but I'd rather leave that for the future, since there are a least two ways to configure the ports. Either manually via extraConfig for each daemon or shifting the standard ports (connPortShift). Is there a good example module for a case like that?
