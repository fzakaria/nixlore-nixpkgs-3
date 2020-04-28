From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 28 Apr 2020 13:53:02 +0000
Message-ID: <81172.rc416631320@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc416451501@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc416451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r416631320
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

I've updated `ferm` and `shorewall`. `ferm` test is passing but `shorewall` doesn't have a module and test so not sure if it's working. Added some release notes too.
Still not sure what to do with `k3s` but it seems [`ipset` functionality could be disabled](https://github.com/rancher/k3s/issues/959#issuecomment-571903142) too.
