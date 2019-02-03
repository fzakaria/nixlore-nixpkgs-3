From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ndppd module: refactor and fix
Date: Sun, 03 Feb 2019 15:41:40 +0000
Message-ID: <55122.rc253307059@nixpkgs.nixlore.dev>
In-Reply-To: <55122.patch.f1b91b5726c9@nixpkgs.nixlore.dev>
References: <55122@nixpkgs.nixlore.dev> <55122.patch.f1b91b5726c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55122#discussion_r253307059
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

as discussed with you, we probably want to set the machines with dhcp up.
