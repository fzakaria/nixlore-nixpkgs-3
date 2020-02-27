From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] percona-server56: 5.6.43-84.3 -> 5.6.47-87.0 and add nixos test
Date: Thu, 27 Feb 2020 00:13:18 +0000
Message-ID: <81151.c591709984@nixpkgs.nixlore.dev>
In-Reply-To: <81151@nixpkgs.nixlore.dev>
References: <81151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81151#issuecomment-591709984
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output from test that went oom with default memorySize

```
percona # [   16.480079] vsmpf2pvll6kmdfw9lg6cb0qil0j7ykl-mysql-setup[868]: MySQL daemon not yet started. Waiting for 1 second...
percona # [   16.869199] mysqld invoked oom-killer: gfp_mask=0x100cca(GFP_HIGHUSER_MOVABLE), order=0, oom_score_adj=0
percona # [   16.870431] CPU: 0 PID: 867 Comm: mysqld Not tainted 5.4.22 #1-NixOS
percona # [   16.871241] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.12.0-59-gc9ba5276e321-prebuilt.qemu.org 04/01/2014
percona # [   16.872679] Call Trace:
percona # [   16.873014]  dump_stack+0x66/0x90
percona # [   16.873470]  dump_header+0x4a/0x1df
percona # [   16.873906]  out_of_memory.cold+0xa/0x7e
percona # [   16.874424]  __alloc_pages_slowpath+0xd0c/0xde0
percona # [   16.874993]  __alloc_pages_nodemask+0x2cc/0x320
percona # [   16.875586]  pagecache_get_page+0xb8/0x260
percona # [   16.876090]  filemap_fault+0x415/0x8d0
percona # [   16.876582]  ? __alloc_pages_nodemask+0x2cc/0x320
percona # [   16.877174]  ? mem_cgroup_charge_statistics+0x4c/0xd0
percona # [   16.877838]  ? xas_load+0x5/0x70
percona # [   16.878265]  ? xas_find+0x16c/0x1b0
percona # [   16.878703]  ? filemap_map_pages+0x249/0x340
percona # [   16.879242]  __do_fault+0x37/0x90
percona # [   16.879679]  __handle_mm_fault+0xbf4/0x10f0
percona # [   16.880206]  handle_mm_fault+0xc4/0x1f0
percona # [   16.880719]  do_user_addr_fault+0x1c4/0x440
percona # [   16.881249]  async_page_fault+0x34/0x40
percona # [   16.881758] RIP: 0033:0x7f0ea20ff7fd
percona # [   16.882212] Code: Bad RIP value.
percona # [   16.882642] RSP: 002b:00007fffa88e7ab8 EFLAGS: 00010206
percona # [   16.883297] RAX: 0000000000000000 RBX: 0000000000000020 RCX: 0000000001f52840
percona # [   16.884197] RDX: 00007f0e8e9fd040 RSI: 0000000000000000 RDI: 00007f0e8ee11000
percona # [   16.885101] RBP: 00007fffa88e7ae0 R08: 00007f0e8e9fd040 R09: 0000000000000000
percona # [   16.886004] R10: 0000000000000022 R11: 0000000000000246 R12: 0000000002366800
percona # [   16.886907] R13: 000000000000000a R14: 0000000000000192 R15: 0000000000000400
percona # [   16.887832] Mem-Info:
percona # [   16.888130] active_anon:75396 inactive_anon:962 isolated_anon:0
percona # [   16.888130]  active_file:10 inactive_file:6 isolated_file:0
percona # [   16.888130]  unevictable:0 dirty:2 writeback:0 unstable:0
percona # [   16.888130]  slab_reclaimable:3669 slab_unreclaimable:4431
percona # [   16.888130]  mapped:7 shmem:1043 pagetables:433 bounce:0
percona # [   16.888130]  free:1427 free_pcp:17 free_cma:0
percona # [   16.892091] Node 0 active_anon:301584kB inactive_anon:3848kB active_file:40kB inactive_file:24kB unevictable:0kB isolated(anon):0kB isolated(file):0kB mapped:28kB dirty:8kB writeback:0kB shmem:4172kB shmem_thp: 0kB shmem_pmdmapped: 0kB anon_thp: 0kB writeback_tmp:0kB unstable:0kB all_unreclaimable? no
percona # [   16.895439] Node 0 DMA free:1404kB min:104kB low:128kB high:152kB active_anon:14400kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:15992kB managed:15908kB mlocked:0kB kernel_stack:0kB pagetables:32kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
percona # [   16.898965] lowmem_reserve[]: 0 327 327 327 327
percona # [   16.899620] Node 0 DMA32 free:4304kB min:4308kB low:4872kB high:5436kB active_anon:287164kB inactive_anon:3848kB active_file:40kB inactive_file:24kB unevictable:0kB writepending:24kB present:376684kB managed:350424kB mlocked:0kB kernel_stack:1280kB pagetables:1700kB bounce:0kB free_pcp:68kB local_pcp:68kB free_cma:0kB
percona # [   16.903533] lowmem_reserve[]: 0 0 0 0 0
percona # [   16.904206] Node 0 DMA: 1*4kB (U) 1*8kB (M) 1*16kB (M) 1*32kB (M) 1*64kB (U) 2*128kB (UM) 2*256kB (UM) 1*512kB (M) 0*1024kB 0*2048kB 0*4096kB = 1404kB
percona # [   16.906314] Node 0 DMA32: 58*4kB (UE) 75*8kB (UE) 58*16kB (UME) 46*32kB (UME) 11*64kB (ME) 1*128kB (M) 1*256kB (M) 0*512kB 0*1024kB 0*2048kB 0*4096kB = 4320kB
percona # [   16.908563] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
percona # [   16.910069] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
percona # [   16.911681] 1064 total pagecache pages
percona # [   16.912342] 0 pages in swap cache
percona # [   16.912986] Swap cache stats: add 0, delete 0, find 0/0
percona # [   16.913762] Free swap  = 0kB
percona # [   16.914288] Total swap = 0kB
percona # [   16.914783] 98169 pages RAM
percona # [   16.915276] 0 pages HighMem/MovableOnly
percona # [   16.915886] 6586 pages reserved
percona # [   16.916418] 0 pages cma reserved
percona # [   16.916929] Tasks state (memory values in pages):
percona # [   16.917644] [  pid  ]   uid  tgid total_vm      rss pgtables_bytes swapents oom_score_adj name
percona # [   16.918955] [    417]     0   417     6826      187    69632        0          -250 systemd-journal
percona # [   16.920291] [    423]     0   423     5596      259    73728        0         -1000 systemd-udevd
percona # [   16.921434] [    529]     0   529     7880      514    98304        0             0 systemd-udevd
percona # [   16.922567] [    530]     0   530     5595      277    86016        0             0 systemd-udevd
percona # [   16.923702] [    531]     0   531     5572      272    86016        0             0 systemd-udevd
percona # [   16.924840] [    532]     0   532     5573      270    86016        0             0 systemd-udevd
percona # [   16.926037] [    533]     0   533     5564      264    86016        0             0 systemd-udevd
percona # [   16.927199] [    534]     0   534     5564      252    86016        0             0 systemd-udevd
percona # [   16.928356] [    535]     0   535     7634      272    90112        0             0 systemd-udevd
percona # [   16.929644] [    536]     0   536     7643      306    90112        0             0 systemd-udevd
percona # [   16.930943] [    537]     0   537     7664      330    90112        0             0 systemd-udevd
percona # [   16.932224] [    544]     0   544     5564      261    86016        0             0 systemd-udevd
percona # [   16.933484] [    607]     0   607    54766      207    61440        0             0 sh
percona # [   16.934735] [    623]     4   623     1641      121    53248        0          -900 dbus-daemon
percona # [   16.936122] [    731]     0   731    54266       10    53248        0             0 agetty
percona # [   16.937457] [    735]     0   735     2668      137    57344        0             0 systemd-logind
percona # [   16.938978] [    796] 64015   796   149785       57   122880        0             0 nscd
percona # [   16.940408] [    814]     0   814      781      101    40960        0             0 dhcpcd
percona # [   16.941777] [    867]    84   867    85265    71568   663552        0             0 mysqld
percona # [   16.943246] [    868]     0   868    54461       99    61440        0             0 vsmpf2pvll6kmdf
percona # [   16.944731] [    869]     0   869    54683       19    53248        0             0 sleep
percona # [   16.945940] Kernel panic - not syncing: Out of memory: compulsory panic_on_oom is enabled
percona # [   16.947127] CPU: 0 PID: 867 Comm: mysqld Not tainted 5.4.22 #1-NixOS
percona # [   16.948084] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.12.0-59-gc9ba5276e321-prebuilt.qemu.org 04/01/2014
percona # [   16.949624] Call Trace:
percona # [   16.949959]  dump_stack+0x66/0x90
percona # [   16.950435]  panic+0x101/0x2c8
percona # [   16.950849]  out_of_memory.cold+0x2f/0x7e
percona # [   16.951387]  __alloc_pages_slowpath+0xd0c/0xde0
percona # [   16.951997]  __alloc_pages_nodemask+0x2cc/0x320
percona # [   16.952622]  pagecache_get_page+0xb8/0x260
percona # [   16.953266]  filemap_fault+0x415/0x8d0
percona # [   16.953821]  ? __alloc_pages_nodemask+0x2cc/0x320
percona # [   16.954429]  ? mem_cgroup_charge_statistics+0x4c/0xd0
percona # [   16.955088]  ? xas_load+0x5/0x70
percona # [   16.955495]  ? xas_find+0x16c/0x1b0
percona # [   16.955944]  ? filemap_map_pages+0x249/0x340
percona # [   16.956486]  __do_fault+0x37/0x90
percona # [   16.956923]  __handle_mm_fault+0xbf4/0x10f0
percona # [   16.957450]  handle_mm_fault+0xc4/0x1f0
percona # [   16.957945]  do_user_addr_fault+0x1c4/0x440
percona # [   16.958487]  async_page_fault+0x34/0x40
percona # [   16.959006] RIP: 0033:0x7f0ea20ff7fd
percona # [   16.959486] Code: Bad RIP value.
percona # [   16.960004] RSP: 002b:00007fffa88e7ab8 EFLAGS: 00010206
percona # [   16.960814] RAX: 0000000000000000 RBX: 0000000000000020 RCX: 0000000001f52840
percona # [   16.961795] RDX: 00007f0e8e9fd040 RSI: 0000000000000000 RDI: 00007f0e8ee11000
percona # [   16.962774] RBP: 00007fffa88e7ae0 R08: 00007f0e8e9fd040 R09: 0000000000000000
percona # [   16.963817] R10: 0000000000000022 R11: 0000000000000246 R12: 0000000002366800
percona # [   16.964871] R13: 000000000000000a R14: 0000000000000192 R15: 0000000000000400
percona # [   16.966094] Kernel Offset: 0x11600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
percona # [   16.967802] Rebooting in 1 seconds..
```
