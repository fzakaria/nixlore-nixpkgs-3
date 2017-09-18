From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: add initrd-network-ssh test
Date: Mon, 18 Sep 2017 13:28:52 +0000
Message-ID: <29528.rc139421503@nixpkgs.nixlore.dev>
In-Reply-To: <29528.r63349003@nixpkgs.nixlore.dev>
References: <29528@nixpkgs.nixlore.dev> <29528.r63349003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29528#discussion_r139421503
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dropbear.nix b/nixos/tests/dropbear.nix
> @@ -0,0 +1,76 @@
> [...]
> +      { config, pkgs, ... }:
> +      {
> +        boot.kernelParams = [
> +          "ip=${
> +            (head config.networking.interfaces.eth1.ip4).address
> +          }:::255.255.255.0::eth1:none"
> +        ];
> +        networking.usePredictableInterfaceNames = false;

Since you shutdown the server from the initrd on success, systemd will never be started which makes setting this option useless.
