From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 16:41:26 +0000
Message-ID: <42087.c397824468@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-397824468
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system log, with this patch, looks somewhat like this:
```
Jun 16 02:37:00 tsugumi systemd[1]: Started udev Wait for Complete Device Initialization.
Jun 16 02:37:00 tsugumi audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-udev-settle comm="systemd" exe="/nix/store/6dkz6azki0bag13m6vccy7bi41n9dak3-systemd-237/lib/>
Jun 16 02:37:00 tsugumi kernel: kauditd_printk_skb: 244 callbacks suppressed
Jun 16 02:37:00 tsugumi kernel: audit: type=1130 audit(1529113020.589:95): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-udev-settle comm="systemd" exe="/nix/store/6dkz6azki0bag13m6vccy7>
Jun 16 02:37:00 tsugumi systemd[1]: Starting Import ZFS pool "stash"...
Jun 16 02:37:00 tsugumi zfs-import-stash-start[2307]: importing ZFS pool "stash"...cannot import 'stash': no such pool available
Jun 16 02:37:01 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:02 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:03 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:03 tsugumi kernel: ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
Jun 16 02:37:03 tsugumi kernel: ata1.00: failed to IDENTIFY (I/O error, err_mask=0x100)
Jun 16 02:37:04 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:05 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:06 tsugumi kernel: random: crng init done
Jun 16 02:37:06 tsugumi kernel: random: 7 urandom warning(s) missed due to ratelimiting
Jun 16 02:37:06 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:07 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:08 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:09 tsugumi zfs-import-stash-start[2307]: cannot import 'stash': no such pool available
Jun 16 02:37:09 tsugumi kernel: ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
Jun 16 02:37:09 tsugumi kernel: ata1.00: ATA-7: INTEL SSDSA2M040G2GC, 2CV102HD, max UDMA/133
Jun 16 02:37:09 tsugumi kernel: ata1.00: 78165360 sectors, multi 16: LBA48 NCQ (depth 31/32)
Jun 16 02:37:09 tsugumi kernel: ata1.00: configured for UDMA/133
Jun 16 02:37:09 tsugumi kernel: scsi 0:0:0:0: Direct-Access     ATA      INTEL SSDSA2M040 02HD PQ: 0 ANSI: 5
Jun 16 02:37:09 tsugumi kernel: ata1.00: Enabling discard_zeroes_data
Jun 16 02:37:09 tsugumi kernel: sd 0:0:0:0: [sda] 78165360 512-byte logical blocks: (40.0 GB/37.3 GiB)
Jun 16 02:37:09 tsugumi kernel: sd 0:0:0:0: [sda] Write Protect is off
Jun 16 02:37:09 tsugumi kernel: sd 0:0:0:0: [sda] Mode Sense: 00 3a 00 00
Jun 16 02:37:09 tsugumi kernel: sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun 16 02:37:09 tsugumi kernel: ata1.00: Enabling discard_zeroes_data
Jun 16 02:37:09 tsugumi kernel:  sda: sda1 sda2
Jun 16 02:37:09 tsugumi kernel: ata1.00: Enabling discard_zeroes_data
Jun 16 02:37:09 tsugumi kernel: sd 0:0:0:0: [sda] Attached SCSI disk
Jun 16 02:37:10 tsugumi kernel: ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Jun 16 02:37:10 tsugumi kernel: ata2.00: ATA-10: ST8000DM002-1YW112, DN02, max UDMA/133
Jun 16 02:37:10 tsugumi kernel: ata2.00: 15628053168 sectors, multi 16: LBA48 NCQ (depth 31/32), AA
Jun 16 02:37:10 tsugumi kernel: ata2.00: configured for UDMA/133
Jun 16 02:37:10 tsugumi kernel: scsi 1:0:0:0: Direct-Access     ATA      ST8000DM002-1YW1 DN02 PQ: 0 ANSI: 5
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] 15628053168 512-byte logical blocks: (8.00 TB/7.28 TiB)
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] 4096-byte physical blocks
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] Write Protect is off
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] Mode Sense: 00 3a 00 00
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun 16 02:37:10 tsugumi kernel:  sdb: sdb1 sdb9
Jun 16 02:37:10 tsugumi kernel: sd 1:0:0:0: [sdb] Attached SCSI disk
Jun 16 02:37:10 tsugumi kernel: ata3: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Jun 16 02:37:10 tsugumi kernel: ata3.00: ATA-9: WDC WD80EFZX-68UW8N0, 83.H0A83, max UDMA/133
Jun 16 02:37:10 tsugumi kernel: ata3.00: 15628053168 sectors, multi 16: LBA48 NCQ (depth 31/32), AA
Jun 16 02:37:10 tsugumi kernel: ata3.00: configured for UDMA/133
Jun 16 02:37:10 tsugumi kernel: scsi 2:0:0:0: Direct-Access     ATA      WDC WD80EFZX-68U 0A83 PQ: 0 ANSI: 5
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] 15628053168 512-byte logical blocks: (8.00 TB/7.28 TiB)
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] 4096-byte physical blocks
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] Write Protect is off
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] Mode Sense: 00 3a 00 00
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun 16 02:37:10 tsugumi kernel:  sdc: sdc1 sdc9
Jun 16 02:37:10 tsugumi kernel: sd 2:0:0:0: [sdc] Attached SCSI disk
Jun 16 02:37:11 tsugumi kernel: ata4: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Jun 16 02:37:11 tsugumi kernel: ata4.00: ATA-9: WDC WD80EFZX-68UW8N0, 83.H0A83, max UDMA/133
Jun 16 02:37:11 tsugumi kernel: ata4.00: 15628053168 sectors, multi 16: LBA48 NCQ (depth 31/32), AA
Jun 16 02:37:11 tsugumi kernel: ata4.00: configured for UDMA/133
Jun 16 02:37:11 tsugumi kernel: scsi 3:0:0:0: Direct-Access     ATA      WDC WD80EFZX-68U 0A83 PQ: 0 ANSI: 5
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] 15628053168 512-byte logical blocks: (8.00 TB/7.28 TiB)
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] 4096-byte physical blocks
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] Write Protect is off
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] Mode Sense: 00 3a 00 00
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
Jun 16 02:37:11 tsugumi kernel:  sdd: sdd1 sdd2
Jun 16 02:37:11 tsugumi kernel: sd 3:0:0:0: [sdd] Attached SCSI disk
Jun 16 02:37:11 tsugumi kernel: ata5: SATA link down (SStatus 0 SControl 300)
```
