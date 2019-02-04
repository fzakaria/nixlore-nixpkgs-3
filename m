From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ndppd module: refactor and fix
Date: Mon, 04 Feb 2019 20:50:20 +0000
Message-ID: <55122.rc253640634@nixpkgs.nixlore.dev>
In-Reply-To: <55122.rc253307059@nixpkgs.nixlore.dev>
References: <55122@nixpkgs.nixlore.dev> <55122.rc253307059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55122#discussion_r253640634
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ndppd.nix b/nixos/tests/ndppd.nix
> @@ -0,0 +1,61 @@
> [...]
> +    };
> +    server = { pkgs, ... }: {
> +      boot.kernel.sysctl = {
> +        "net.ipv6.conf.all.forwarding" = "1";
> +        "net.ipv6.conf.default.forwarding" = "1";
> +      };
> +      environment.systemPackages = [ pkgs.tcpdump ];
> +      networking.useDHCP = false;

we'll keep that as-is for now. The static network configuration makes actually the test easier to understand as it's more obvious which interface and subnet is used for `ndppd`.
