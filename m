From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable all features in kernel
Date: Mon, 14 Oct 2019 13:56:03 +0000
Message-ID: <66841.rc334494821@nixpkgs.nixlore.dev>
In-Reply-To: <66841.rc334416730@nixpkgs.nixlore.dev>
References: <66841@nixpkgs.nixlore.dev> <66841.rc334416730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66841#discussion_r334494821
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -145,12 +145,50 @@ let
> [...]
> +      NETFILTER_XT_MATCH_IPCOMP   = whenAtLeast "5.2" module;
>        NF_TABLES_IPV4              = whenAtLeast "4.17" yes;
> +      NFT_REJECT_IPV4             = whenAtLeast "5.2" module;
> +      NFT_DUP_IPV4                = whenAtLeast "5.2" module;
> +      NFT_FIB_IPV4                = whenAtLeast "5.2" module;
>        NF_TABLES_ARP               = whenAtLeast "4.17" yes;
> +      NF_FLOW_TABLE_IPV4          = whenAtLeast "5.2" module;
> +      NF_LOG_ARP                  = whenAtLeast "5.2" module;

First saved default.config, then added the nftables options.
`diff -Nuar default.config default_nft.config`

I suggested that a full replacement iptables firewall requires all the features of nftables.

Rechecked PR.
