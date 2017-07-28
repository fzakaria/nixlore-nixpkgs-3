From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Fri, 28 Jul 2017 18:33:49 +0000
Message-ID: <27602.c318730299@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-318730299
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, good catch. It's much better than the hacks I needed to get initrd to include it!

I've made some progress on this. The system is stable, all 4 CPUs are usable with that dtb patch, and I'm using it as an `aarch64` build server for NixOps deployments.

However, when I try to compile GHC and friends, the system becomes basically unusable (though not quite dead) and I start getting page allocation stalls:
```
Jul 27 20:56:05 heaviside kernel: systemd-journal: page allocation stalls for 13900ms, order:2, mode:0x17000c0(GFP_KERNEL_ACCOUNT|__GFP_
Jul 27 20:56:35 heaviside kernel: systemd-journal cpuset=/ mems_allowed=0
Jul 27 20:56:41 heaviside kernel: CPU: 0 PID: 527 Comm: systemd-journal Not tainted 4.12.0 #1-NixOS
Jul 27 20:56:42 heaviside kernel: Hardware name: NVIDIA Jetson TX1 Developer Kit (DT)
Jul 27 20:56:42 heaviside kernel: Call trace:
Jul 27 20:56:42 heaviside kernel: [<ffff00000808a168>] dump_backtrace+0x0/0x290
Jul 27 20:56:43 heaviside kernel: [<ffff00000808a4d4>] show_stack+0x24/0x30
Jul 27 20:56:43 heaviside kernel: [<ffff0000084abb28>] dump_stack+0x98/0xb8
Jul 27 20:56:43 heaviside kernel: [<ffff0000081f9548>] warn_alloc+0xe8/0x170
Jul 27 20:56:43 heaviside kernel: [<ffff0000081fa134>] __alloc_pages_nodemask+0xad4/0xe48
Jul 27 20:56:43 heaviside kernel: [<ffff0000080cdef4>] copy_process.isra.7.part.8+0x13c/0x15b8
Jul 27 20:56:43 heaviside kernel: [<ffff0000080cf50c>] _do_fork+0xbc/0x3e8
Jul 27 20:56:43 heaviside kernel: [<ffff0000080cf9ac>] SyS_clone+0x4c/0x60
Jul 27 20:56:43 heaviside kernel: [<ffff00000808378c>] __sys_trace_return+0x0/0x4
Jul 27 20:56:44 heaviside kernel: Mem-Info:
Jul 27 20:56:44 heaviside kernel: active_anon:699676 inactive_anon:140671 isolated_anon:102
                                   active_file:1023 inactive_file:877 isolated_file:0
                                   unevictable:0 dirty:6 writeback:22116 unstable:0
                                   slab_reclaimable:5131 slab_unreclaimable:7161
                                   mapped:1459 shmem:76 pagetables:2522 bounce:0
                                   free:15906 free_pcp:0 free_cma:3203
Jul 27 20:56:44 heaviside kernel: Node 0 active_anon:2798704kB inactive_anon:562684kB active_file:4092kB inactive_file:3508kB unevictabl
Jul 27 20:56:44 heaviside kernel: Node 0 DMA free:37848kB min:18976kB low:23720kB high:28464kB active_anon:1064840kB inactive_anon:37390
Jul 27 20:56:47 heaviside kernel: lowmem_reserve[]: 0 1982 1982
Jul 27 20:56:49 heaviside kernel: Node 0 Normal free:25776kB min:26076kB low:32592kB high:39108kB active_anon:1735004kB inactive_anon:18
Jul 27 20:56:50 heaviside kernel: lowmem_reserve[]: 0 0 0
Jul 27 20:56:50 heaviside kernel: Node 0 DMA: 74*4kB (UMEC) 53*8kB (UMEC) 50*16kB (UMEC) 50*32kB (UMEC) 27*64kB (UMEC) 23*128kB (UMEC) 1
Jul 27 20:56:50 heaviside kernel: Node 0 Normal: 153*4kB (UMEH) 144*8kB (UMEH) 146*16kB (UMEH) 107*32kB (UMEH) 45*64kB (UEH) 14*128kB (M
Jul 27 20:56:50 heaviside kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
Jul 27 20:56:50 heaviside kernel: 36554 total pagecache pages
Jul 27 20:56:50 heaviside kernel: 34514 pages in swap cache
Jul 27 20:56:51 heaviside kernel: Swap cache stats: add 409923, delete 375441, find 228513/239106
Jul 27 20:56:51 heaviside kernel: Free swap  = 542612kB
Jul 27 20:56:51 heaviside kernel: Total swap = 1048572kB
Jul 27 20:56:51 heaviside kernel: 917504 pages RAM
Jul 27 20:56:53 heaviside kernel: 0 pages HighMem/MovableOnly
Jul 27 20:56:53 heaviside kernel: 37867 pages reserved
Jul 27 20:56:53 heaviside kernel: 4096 pages cma reserved
Jul 27 20:56:53 heaviside kernel: top: page allocation stalls for 11316ms, order:0, mode:0x16040d0(GFP_TEMPORARY|__GFP_COMP|__GFP_NOTRAC
Jul 27 20:56:53 heaviside kernel: top cpuset=/ mems_allowed=0
Jul 27 20:56:54 heaviside kernel: CPU: 1 PID: 1954 Comm: top Not tainted 4.12.0 #1-NixOS
Jul 27 20:56:54 heaviside kernel: Hardware name: NVIDIA Jetson TX1 Developer Kit (DT)
Jul 27 20:56:54 heaviside kernel: Call trace:
Jul 27 20:56:55 heaviside kernel: [<ffff00000808a168>] dump_backtrace+0x0/0x290
Jul 27 20:56:55 heaviside kernel: [<ffff00000808a4d4>] show_stack+0x24/0x30
Jul 27 20:56:55 heaviside kernel: [<ffff0000084abb28>] dump_stack+0x98/0xb8
Jul 27 20:56:55 heaviside kernel: [<ffff0000081f9548>] warn_alloc+0xe8/0x170
Jul 27 20:56:55 heaviside kernel: [<ffff0000081fa134>] __alloc_pages_nodemask+0xad4/0xe48
Jul 27 20:56:55 heaviside kernel: [<ffff0000082560ac>] alloc_pages_current+0x9c/0x140
Jul 27 20:56:55 heaviside kernel: [<ffff00000825fa80>] new_slab+0x378/0x618
Jul 27 20:56:55 heaviside kernel: [<ffff000008261ff8>] ___slab_alloc+0x380/0x5c8
Jul 27 20:56:55 heaviside kernel: [<ffff000008262294>] __slab_alloc.isra.23+0x54/0x70
Jul 27 20:56:56 heaviside kernel: [<ffff000008263434>] kmem_cache_alloc+0x24c/0x280
Jul 27 20:56:56 heaviside kernel: [<ffff00000830518c>] proc_alloc_inode+0x24/0x50
Jul 27 20:56:56 heaviside kernel: [<ffff0000082a8e84>] alloc_inode+0x2c/0xb8
Jul 27 20:56:56 heaviside kernel: [<ffff0000082ab068>] new_inode_pseudo+0x20/0x60
Jul 27 20:56:56 heaviside kernel: [<ffff0000082ab0d0>] new_inode+0x28/0x48
Jul 27 20:56:57 heaviside kernel: [<ffff000008309854>] proc_pid_make_inode+0x2c/0xf0
Jul 27 20:56:57 heaviside kernel: [<ffff000008309a08>] proc_pident_instantiate+0x38/0xd0
Jul 27 20:56:57 heaviside kernel: [<ffff000008309b54>] proc_pident_lookup+0xb4/0x128
Jul 27 20:56:57 heaviside kernel: [<ffff000008309c90>] proc_tgid_base_lookup+0x38/0x48
Jul 27 20:56:57 heaviside kernel: [<ffff00000829afd8>] path_openat+0xe88/0xfe0
Jul 27 20:56:58 heaviside kernel: [<ffff00000829c374>] do_filp_open+0x6c/0xe8
Jul 27 20:56:59 heaviside kernel: [<ffff00000828774c>] do_sys_open+0x14c/0x220
Jul 27 20:56:59 heaviside kernel: [<ffff0000082878a4>] SyS_openat+0x3c/0x50
Jul 27 20:56:59 heaviside kernel: [<ffff000008083730>] el0_svc_naked+0x24/0x28
Jul 27 20:56:59 heaviside kernel: Mem-Info:
Jul 27 20:56:59 heaviside kernel: active_anon:700406 inactive_anon:140700 isolated_anon:32
                                   active_file:1534 inactive_file:1904 isolated_file:0
                                   unevictable:0 dirty:40 writeback:21244 unstable:0
                                   slab_reclaimable:5044 slab_unreclaimable:7193
                                   mapped:2754 shmem:77 pagetables:2613 bounce:0
                                   free:13801 free_pcp:0 free_cma:3203
Jul 27 20:56:59 heaviside kernel: Node 0 active_anon:2801624kB inactive_anon:562800kB active_file:6136kB inactive_file:7616kB unevictabl
Jul 27 20:56:59 heaviside kernel: Node 0 DMA free:29720kB min:18976kB low:23720kB high:28464kB active_anon:1015108kB inactive_anon:42337
Jul 27 20:56:59 heaviside kernel: lowmem_reserve[]: 0 1982 1982
Jul 27 20:56:59 heaviside kernel: Node 0 Normal free:25484kB min:26076kB low:32592kB high:39108kB active_anon:1786608kB inactive_anon:13
Jul 27 20:56:59 heaviside kernel: lowmem_reserve[]: 0 0 0
Jul 27 20:56:59 heaviside kernel: Node 0 DMA: 61*4kB (UMEC) 37*8kB (UMEC) 42*16kB (UMEC) 35*32kB (UMEC) 13*64kB (UMEC) 3*128kB (UEC) 3*2
Jul 27 20:56:59 heaviside kernel: Node 0 Normal: 171*4kB (UMEH) 162*8kB (UEH) 142*16kB (UMEH) 97*32kB (UMEH) 45*64kB (UMEH) 12*128kB (UE
Jul 27 20:56:59 heaviside kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
Jul 27 20:56:59 heaviside kernel: 28079 total pagecache pages
Jul 27 20:56:59 heaviside kernel: 24538 pages in swap cache
Jul 27 20:56:59 heaviside kernel: Swap cache stats: add 441834, delete 417331, find 228544/239159
Jul 27 20:56:59 heaviside kernel: Free swap  = 415124kB
Jul 27 20:56:59 heaviside kernel: Total swap = 1048572kB
Jul 27 20:56:59 heaviside kernel: 917504 pages RAM
Jul 27 20:56:59 heaviside kernel: 0 pages HighMem/MovableOnly
Jul 27 20:56:59 heaviside kernel: 37867 pages reserved
Jul 27 20:56:59 heaviside kernel: 4096 pages cma reserved
```
This does not appear to be a commonly-reported error on this hardware, but not many people are running a mainline kernel on it, either. I have only tried Linux 4.12 so far, so it's possible that an earlier kernel will not have this issue.

I think my next step will be to create a derivation to build the official NVIDIA Linux 4.4 kernel. Besides hopefully fixing this allocation issue, there are a bunch of important features missing from the mainline kernel for this hardware, like power management, fan settings, CPU and memory speed settings, etc. (not to mention all the GPU stuff).

Most of the changes I've made so far are pretty hacky and not yet ready for a pull request, but one thing that was straightforward and should be clean enough to merge is the u-boot support I added for Jetson TX1 and Jetson TX2. Are you interested in that?

(BTW, I now have a Jetson TX2, as well. It cannot currently boot NixOS at all. Using the `aarch64` installer image, it hangs after `udev` is activated. When I try to boot the SD card that I'm using in my TX1, it can't even mount rootfs and keeps generating LVM read errors over and over. I haven't had time to look into that yet as I'm concentrating on making the TX1 completely stable first.)
