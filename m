From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:38:36 +0000
Message-ID: <44556.rc208163702@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208010276@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208010276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208163702
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -0,0 +1,163 @@
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "certmgr";
> +
> +  machine = { config, lib, pkgs, ... }:
> +  {
> +    networking.firewall.allowedTCPPorts = with config.services; [ cfssl.port certmgr.metricsPort ];
> +    networking.extraHosts = lib.concatStringsSep "\n" [ "127.0.0.1 imp.example.org decl.example.org" ];

Fixed in https://github.com/NixOS/nixpkgs/pull/44556/commits/a94946e1505852aa7d8e0e7700af74e38c38819b
