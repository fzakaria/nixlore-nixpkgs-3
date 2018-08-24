From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: enable works in linux kernel 4.17 and 4.18
Date: Fri, 24 Aug 2018 16:15:48 +0000
Message-ID: <45586.c415808145@nixpkgs.nixlore.dev>
In-Reply-To: <45586@nixpkgs.nixlore.dev>
References: <45586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45586#issuecomment-415808145
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff -Nuar kernel_4.14.txt kernel_4.17.txt | grep NF_TABLES

```
 CONFIG_NF_TABLES=m
-CONFIG_NF_TABLES_INET=m
-CONFIG_NF_TABLES_NETDEV=m
+# CONFIG_NF_TABLES_INET is not set
+# CONFIG_NF_TABLES_NETDEV is not set
-CONFIG_NF_TABLES_IPV4=m
-CONFIG_NF_TABLES_ARP=m
+# CONFIG_NF_TABLES_IPV4 is not set
+# CONFIG_NF_TABLES_ARP is not set
-CONFIG_NF_TABLES_IPV6=m
+# CONFIG_NF_TABLES_IPV6 is not set
-CONFIG_NF_TABLES_BRIDGE=m
+# CONFIG_NF_TABLES_BRIDGE is not set
```
Disabled NF_TABLES on kernel 4.17
