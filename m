From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable all features in kernel
Date: Tue, 15 Oct 2019 13:02:08 +0000
Message-ID: <66841.rc334936651@nixpkgs.nixlore.dev>
In-Reply-To: <66841.rc334875794@nixpkgs.nixlore.dev>
References: <66841@nixpkgs.nixlore.dev> <66841.rc334875794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66841#discussion_r334936651
X-GitHub-Login: Izorkin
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

This code not work - `if whenBetween "4.19" "5.3" then yes else whenAtLeast "5.3" module;` don't know how to fix.
On the 5.3 kernel, this parameter is turned on automatically.
