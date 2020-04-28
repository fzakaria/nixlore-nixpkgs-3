From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 28 Apr 2020 09:20:45 +0000
Message-ID: <81172.rc416462507@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc416451501@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc416451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r416462507
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16568,9 +16568,9 @@ in
>    iputils = hiPrio (callPackage ../os-specific/linux/iputils { });
>    # hiPrio for collisions with inetutils (ping and tftpd.8.gz)
>  
> -  iptables = iptables-legacy;
> -  iptables-legacy = callPackage ../os-specific/linux/iptables { };
> -  iptables-nftables-compat = callPackage ../os-specific/linux/iptables { nftablesCompat = true; };
> +  iptables = iptables-nftables-compat;
> +  iptables-legacy = callPackage ../os-specific/linux/iptables { nftablesCompat = false; };

`ferm` and `shorewall` doesn't support `iptables-nftables` and [never](https://github.com/MaxKellermann/ferm/issues/35#issuecomment-386091563) [will](https://sourceforge.net/p/shorewall/mailman/message/35492188/) so yes, it will break. Maybe we should mark them as broken?
