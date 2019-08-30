From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbtop: init at 1.0
Date: Fri, 30 Aug 2019 16:00:06 +0000
Message-ID: <67758.c526655927@nixpkgs.nixlore.dev>
In-Reply-To: <67758@nixpkgs.nixlore.dev>
References: <67758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67758#issuecomment-526655927
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds and runs for me on NixOS x86_64, but then I continued testing by repeatedly starting `usbtop` during a `btrfs scrub start ...` on a problem-free Samsung MUF 256GB, and got:

```
Aug 30 15:34:34 plato kernel: usb 4-2: usbfs: USBDEVFS_CONTROL failed cmd usbtop rqt 128 rq 6 len 273 ret -110
Aug 30 15:34:45 plato kernel: usb 4-2: usbfs: USBDEVFS_CONTROL failed cmd usbtop rqt 128 rq 6 len 273 ret -110
Aug 30 15:34:51 plato kernel: usb 4-2: usbfs: USBDEVFS_CONTROL failed cmd usbtop rqt 128 rq 6 len 273 ret -110
Aug 30 15:35:02 plato kernel: xhci_hcd 0000:26:00.0: Timeout while waiting for setup device command
Aug 30 15:35:02 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:03 plato kernel: usb 4-2: device not accepting address 2, error -71
Aug 30 15:35:03 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:03 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:03 plato kernel: usb 4-2: device not accepting address 2, error -71
Aug 30 15:35:03 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:04 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:04 plato kernel: usb 4-2: device not accepting address 2, error -71
Aug 30 15:35:04 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:04 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:04 plato kernel: usb 4-2: device not accepting address 2, error -71
Aug 30 15:35:04 plato kernel: usb 4-2: USB disconnect, device number 2
Aug 30 15:35:04 plato kernel: print_req_error: I/O error, dev sdc, sector 18620416
Aug 30 15:35:04 plato kernel: print_req_error: I/O error, dev sdc, sector 18622464
Aug 30 15:35:04 plato kernel: print_req_error: I/O error, dev sdc, sector 18620416
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 1, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 2, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 3, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448376832 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 4, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 5, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 6, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448380928 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 7, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 8, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 9, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448385024 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): bdev /dev/mapper/Samsung-256-1 errs: wr 0, rd 10, flush 0, corrupt 0, gen 0
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448389120 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448393216 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448397312 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448401408 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448405504 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448409600 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: BTRFS error (device dm-2): unable to fixup (regular) error at logical 8448413696 on dev /dev/mapper/Samsung-256-1
Aug 30 15:35:04 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:04 plato kernel: print_req_error: I/O error, dev sdc, sector 18620672
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18620928
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18624512
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18621184
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18621440
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18621696
Aug 30 15:35:05 plato kernel: scsi 6:0:0:0: rejecting I/O to dead device
Aug 30 15:35:05 plato kernel: print_req_error: I/O error, dev sdc, sector 18626560
Aug 30 15:35:05 plato usbguard-daemon[829]: [1567179305.077] (W) Ignoring unknown UEvent action: sysfs_devpath=/devices/pci0000:00/0000:00:1c.7/0000:26:00.0/usb4/4-2/4-2:1.0 action=unbind
Aug 30 15:35:05 plato usbguard-daemon[829]: [1567179305.094] (W) Ignoring unknown UEvent action: sysfs_devpath=/devices/pci0000:00/0000:00:1c.7/0000:26:00.0/usb4/4-2 action=unbind
Aug 30 15:35:05 plato usbguard-daemon[829]: [1567179305.096] (A) uid=0 pid=829 device.rule='allow id 090c:1000 serial "0347018060001560" name "Flash Drive FIT" hash "4J1o+D9D9x5kCDQFzzQtlD9SHKZZ9/aASnNPYOLcqnQ=" parent-hash ">
Aug 30 15:35:05 plato kernel: BTRFS: error (device dm-2) in btrfs_commit_transaction:2260: errno=-5 IO failure (Error while writing out transaction)
Aug 30 15:35:05 plato kernel: BTRFS info (device dm-2): forced readonly
Aug 30 15:35:05 plato kernel: BTRFS warning (device dm-2): Skipping commit of aborted transaction.
Aug 30 15:35:05 plato kernel: BTRFS: error (device dm-2) in cleanup_transaction:1860: errno=-5 IO failure
Aug 30 15:35:05 plato kernel: BTRFS info (device dm-2): delayed_refs has NO entry
Aug 30 15:35:05 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:05 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:05 plato kernel: usb 4-2: device not accepting address 3, error -71
Aug 30 15:35:05 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:06 plato kernel: usb 4-2: Device not responding to setup address.
Aug 30 15:35:06 plato kernel: usb 4-2: device not accepting address 4, error -71
Aug 30 15:35:06 plato kernel: usb usb4-port2: attempt power cycle
Aug 30 15:35:11 plato kernel: xhci_hcd 0000:26:00.0: Error while assigning device slot ID
Aug 30 15:35:11 plato kernel: xhci_hcd 0000:26:00.0: Max number of devices this xHCI host supports is 32.
Aug 30 15:35:11 plato kernel: usb usb4-port2: couldn't allocate usb_device
```

![usbtop-btrfs-scrub-50](https://user-images.githubusercontent.com/4458/64034861-00e69380-cb3f-11e9-9549-bc3362ced850.jpg)
