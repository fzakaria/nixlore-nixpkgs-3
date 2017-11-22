From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Munin: Fix broken plugins
Date: Wed, 22 Nov 2017 20:07:59 +0000
Message-ID: <31916.c346460254@nixpkgs.nixlore.dev>
In-Reply-To: <31916@nixpkgs.nixlore.dev>
References: <31916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31916#issuecomment-346460254
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminds me that I tried to fix this myself, in https://github.com/bjornfor/nixpkgs/commits/munin-master. But while testing I found a regression that I couldn't solve/pinpoint, so I dropped it.

Looking at this PR, I see the same issue I was having. The list of enabled plugins change! Look in /etc/munin/plugins with/without this PR and see the difference.

```patch
$ diff -u before-pr after-pr
--- before-pr	2017-11-22 21:05:02.266009841 +0100
+++ after-pr	2017-11-22 21:05:02.267009844 +0100
@@ -7,10 +7,21 @@
 df
 df_abs
 df_inode
+diskstat_iops_sda
+diskstat_iops_sdb
+diskstat_iops_sdc
+diskstat_iops_sdd
+diskstat_latency_sda
+diskstat_latency_sdb
+diskstat_latency_sdc
+diskstat_latency_sdd
+diskstat_throughput_sda
+diskstat_throughput_sdb
+diskstat_throughput_sdc
+diskstat_throughput_sdd
 entropy
 forks
 fw_packets
-hddtemp_smartctl
 if_docker0
 if_enp3s0
 if_enp4s0
@@ -28,7 +39,6 @@
 interrupts
 irqstats
 load
-meminfo
 memory
 munin_stats
 munin_update
@@ -42,11 +52,11 @@
 nfsd4
 open_files
 open_inodes
-port_36113
-port_38357
-port_40641
-port_42059
+port_33867
+port_34535
+port_34809
 port_51413
+port_59903
 port_apcupsd
 port_domain
 port_git
```

BTW, I don't think we should remove "apc_nis" plugin. It's easier to disable it from user config than to bring it back if deleted by the NixOS module. (Also, I have APC UPS.)
