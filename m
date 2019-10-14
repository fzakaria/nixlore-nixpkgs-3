From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable all features in kernel
Date: Mon, 14 Oct 2019 10:28:35 +0000
Message-ID: <66841.rc334416730@nixpkgs.nixlore.dev>
In-Reply-To: <66841.patch.c1fd98f6267e@nixpkgs.nixlore.dev>
References: <66841@nixpkgs.nixlore.dev> <66841.patch.c1fd98f6267e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66841#discussion_r334416730
X-GitHub-Login: Mic92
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

Have you checked if any options are not already enabled by default:
i.e. this one: https://cateee.net/lkddb/web-lkddb/NF_LOG_ARP.html
Is there any option you want that was not enabled as a module?
To me it seems like the linux kernel already has sane defaults regarding what nftables enables by default so I would like to see your motivation behind this PR.
