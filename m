From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Wed, 08 Apr 2020 21:58:39 +0000
Message-ID: <84221.rc405839490@nixpkgs.nixlore.dev>
In-Reply-To: <84221.patch.54ad1864617e@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev> <84221.patch.54ad1864617e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#discussion_r405839490
X-GitHub-Login: worldofpeace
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

```suggestion
	  dhcpcd doesn't give IPv4 addresses to bridges by default anymore, so you have
```

just a nitpick, but I don't see it capitalized frequently.
