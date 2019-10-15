From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable all features in kernel
Date: Tue, 15 Oct 2019 16:12:29 +0000
Message-ID: <66841.rc335048056@nixpkgs.nixlore.dev>
In-Reply-To: <66841.rc334875794@nixpkgs.nixlore.dev>
References: <66841@nixpkgs.nixlore.dev> <66841.rc334875794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66841#discussion_r335048056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -145,12 +143,24 @@ let
> [...]
> +      NF_TABLES_NETDEV            = whenAtLeast "4.19" yes;
> +      # IP: Netfilter Configuration
> +      NF_TABLES_IPV4              = yes;
> +      NF_TABLES_ARP               = whenAtLeast "4.19" yes;
> +      # IPv6: Netfilter Configuration
> +      NF_TABLES_IPV6              = yes;
> +      # Bridge Netfilter Configuration
> +      NF_TABLES_BRIDGE            = whenBetween "4.19" "5.3" yes;

This works:

```  
   NF_TABLES_BRIDGE            = mkMerge [
        (whenBetween "4.19" "5.3" yes)
        # on 5.3 this is automatically module
        (whenAtLeast "5.3" module)
   ];
```
