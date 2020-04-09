From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Thu, 09 Apr 2020 12:02:02 +0000
Message-ID: <84221.rc406154751@nixpkgs.nixlore.dev>
In-Reply-To: <84221.rc405839490@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev> <84221.rc405839490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#discussion_r406154751
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -975,6 +975,14 @@ in
>          message = ''
>            Temporary addresses are only needed when IPv6 is enabled.
>          '';
> +      })) ++ (forEach interfaces (i: {
> +        assertion = cfg.useDHCP -> !builtins.hasAttr i.name cfg.bridges;
> +        message = ''
> +	  ${i.name} is a bridge, while `networking.useDHCP` is enabled.
> +	  Dhcpcd doesn't give IPv4 addresses to bridges by default anymore, so you have

Right, I changed that and rebased to latest `release-20.03`.
