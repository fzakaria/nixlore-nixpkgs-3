From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 12:20:53 +0000
Message-ID: <15226.c217139550@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217139550
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @ is for this:

```
machine#   177 0          0:00 @bin/unionfs /nix/.rw-store=rw:/nix/.ro-store=ro /mnt-root/nix/store
```

Why is there a @?

Full ps before pkill:

```
machine# + ps
machine# PID   USER     TIME   COMMAND
machine#     1 0          0:00 {init} /nix/store/dfhgcb3zhyq1cqkh64x95vvqwnlzqybh-extra-utils/bin/a
sh /init
machine#     2 0          0:00 [kthreadd]
machine#     3 0          0:00 [ksoftirqd/0]
machine#     4 0          0:00 [kworker/0:0]
machine#     5 0          0:00 [kworker/0:0H]
machine#     6 0          0:00 [kworker/u2:0]
machine#     7 0          0:00 [rcu_sched]
machine#     8 0          0:00 [rcu_bh]
machine#     9 0          0:00 [migration/0]
machine#    10 0          0:00 [kdevtmpfs]
machine#    11 0          0:00 [netns]
machine#    12 0          0:00 [perf]
machine#    13 0          0:00 [khungtaskd]
machine#    14 0          0:00 [writeback]
machine#    15 0          0:00 [ksmd]
machine#    16 0          0:00 [khugepaged]
machine#    17 0          0:00 [crypto]
machine#    18 0          0:00 [kintegrityd]
machine#    19 0          0:00 [bioset]
machine#    20 0          0:00 [kblockd]
machine#    21 0          0:00 [devfreq_wq]
machine#    22 0          0:00 [kworker/0:1]
machine#    23 0          0:00 [kswapd0]
machine#    24 0          0:00 [vmstat]
machine#    25 0          0:00 [fsnotify_mark]
machine#    36 0          0:00 [kthrotld]
machine#    37 0          0:00 [deferwq]
machine#    38 0          0:00 [kworker/u2:1]
machine#    54 0          0:00 tee -i /proc/self/fd/8
machine#    55 0          0:00 {init} /nix/store/dfhgcb3zhyq1cqkh64x95vvqwnlzqybh-extra-utils/bin/ash /init
machine#    89 0          0:00 [ata_sff]
machine#    90 0          0:00 [scsi_eh_0]
machine#    91 0          0:00 [scsi_tmf_0]
machine#    92 0          0:00 [scsi_eh_1]
machine#    93 0          0:00 [scsi_tmf_1]
machine#    94 0          0:00 [kworker/u2:2]
machine#    95 0          0:00 [kworker/u2:3]
machine#    96 0          0:00 [khvcd]
machine#    97 0          0:00 [kworker/0:2]
machine#    98 0          0:00 [bioset]
machine#    99 0          0:00 [bioset]
machine#   100 0          0:00 [bioset]
machine#   101 0          0:00 [kworker/0:3]
machine#   104 0          0:00 [kworker/0:1H]
machine#   145 0          0:00 [jbd2/vdb-8]
machine#   146 0          0:00 [ext4-rsv-conver]
machine#   148 0          0:00 [ext4lazyinit]
machine#   177 0          0:00 @bin/unionfs /nix/.rw-store=rw:/nix/.ro-store=ro /mnt-root/nix/store -o allow_other,cow,nonempty,chroot=/mnt-root,max_files=32768,hide_meta_files,dev,suid
machine#   196 0          0:00 ps
```
