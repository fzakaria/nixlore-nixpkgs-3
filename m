From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 28 Apr 2020 09:03:48 +0000
Message-ID: <81172.rc416451501@nixpkgs.nixlore.dev>
In-Reply-To: <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r416451501
X-GitHub-Login: Mic92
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

From my understanding `iptables-legacy` is incompatible when used together with `iptables` as they both use different backends in the kernel. Should we expose `iptables-legacy` in this case at all. If somebody is using `ferm`/`shorewall` and also have docker containers with iptables this would lead to breakages no?
