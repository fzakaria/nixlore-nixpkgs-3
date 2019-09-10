From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Tue, 10 Sep 2019 09:13:30 +0000
Message-ID: <66953.rc322634053@nixpkgs.nixlore.dev>
In-Reply-To: <66953.rc322346351@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.rc322346351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r322634053
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15629,7 +15629,9 @@ in
>  
>    iputils = callPackage ../os-specific/linux/iputils { };
>  
> -  iptables = callPackage ../os-specific/linux/iptables { };
> +  iptables = iptables-legacy;
> +  iptables-legacy = callPackage ../os-specific/linux/iptables { };

Fair enough.
