From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Sat, 31 Aug 2019 13:05:52 +0000
Message-ID: <66953.rc319723614@nixpkgs.nixlore.dev>
In-Reply-To: <66953.rc319722659@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.rc319722659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r319723614
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15485,7 +15485,9 @@ in
>  
>    iputils = callPackage ../os-specific/linux/iputils { };
>  
> -  iptables = callPackage ../os-specific/linux/iptables { };
> +  iptables = iptables-legacy;
> +  iptables-legacy = callPackage ../os-specific/linux/iptables { };
> +  iptables-compat = callPackage ../os-specific/linux/iptables { modeCompat = true; };

On OS archlinux, debian 10 already is used iptables-compat
