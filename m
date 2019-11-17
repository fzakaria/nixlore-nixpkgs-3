From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 13:14:24 +0000
Message-ID: <73505.rc347135843@nixpkgs.nixlore.dev>
In-Reply-To: <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev> <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#discussion_r347135843
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -0,0 +1,61 @@
> [...]
> +      systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
> +      networking = {
> +        useNetworkd = true;
> +        useDHCP = false;
> +        firewall.enable = false;
> +      };
> +      systemd.network = {
> +        enable = true;

this should be redundant with `networking.useNetworkd`.
