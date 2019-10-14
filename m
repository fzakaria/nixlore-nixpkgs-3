From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable all features in kernel
Date: Mon, 14 Oct 2019 16:40:43 +0000
Message-ID: <66841.rc334568383@nixpkgs.nixlore.dev>
In-Reply-To: <66841.rc334416730@nixpkgs.nixlore.dev>
References: <66841@nixpkgs.nixlore.dev> <66841.rc334416730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66841#discussion_r334568383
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

Checked with zcat /proc/config.gz in running system
`diff -Nuar ~/kernel_config_1.txt ~/kernel_config_2.txt`
```
--- /home/lf/kernel_config_1.txt        2019-10-14 19:27:38.759418581 +0300
+++ /home/lf/kernel_config_2.txt        2019-10-14 17:53:32.799282574 +0300
@@ -1085,11 +1085,11 @@
 CONFIG_NETFILTER_CONNCOUNT=m
 CONFIG_NF_CONNTRACK_MARK=y
 CONFIG_NF_CONNTRACK_SECMARK=y
-# CONFIG_NF_CONNTRACK_ZONES is not set
+CONFIG_NF_CONNTRACK_ZONES=y
 CONFIG_NF_CONNTRACK_PROCFS=y
-# CONFIG_NF_CONNTRACK_EVENTS is not set
-# CONFIG_NF_CONNTRACK_TIMEOUT is not set
-# CONFIG_NF_CONNTRACK_TIMESTAMP is not set
+CONFIG_NF_CONNTRACK_EVENTS=y
+CONFIG_NF_CONNTRACK_TIMEOUT=y
+CONFIG_NF_CONNTRACK_TIMESTAMP=y
 CONFIG_NF_CONNTRACK_LABELS=y
 CONFIG_NF_CT_PROTO_DCCP=y
 CONFIG_NF_CT_PROTO_GRE=y
@@ -1107,7 +1107,9 @@
 CONFIG_NF_CONNTRACK_SIP=m
 CONFIG_NF_CONNTRACK_TFTP=m
 CONFIG_NF_CT_NETLINK=m
-# CONFIG_NETFILTER_NETLINK_GLUE_CT is not set
+CONFIG_NF_CT_NETLINK_TIMEOUT=m
+CONFIG_NF_CT_NETLINK_HELPER=m
+CONFIG_NETFILTER_NETLINK_GLUE_CT=y
 CONFIG_NF_NAT=m
 CONFIG_NF_NAT_AMANDA=m
 CONFIG_NF_NAT_FTP=m
```
The first variant is incorrect?
