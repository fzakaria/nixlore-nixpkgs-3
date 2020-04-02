From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Thu, 02 Apr 2020 13:30:29 +0000
Message-ID: <81172.rc402313571@nixpkgs.nixlore.dev>
In-Reply-To: <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r402313571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17119,7 +17119,7 @@ in
>  
>    nettools_mptcp = callPackage ../os-specific/linux/net-tools/mptcp.nix { };
>  
> -  nftables = callPackage ../os-specific/linux/nftables { };
> +  nftables = callPackage ../os-specific/linux/nftables { withXtables = true; };

Can you move the new default to the file instead?
all-packages.nix is hard to navigate:

```suggestion
  nftables = callPackage ../os-specific/linux/nftables { };
```
