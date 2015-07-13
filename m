From: "bernerdschaefer" <bernerdschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resume from hibernate fails in LVM on LUKS setup
Date: Mon, 13 Jul 2015 17:08:10 +0000
Message-ID: <8803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8803
X-GitHub-Login: bernerdschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My LVM setup is described here: https://robots.thoughtbot.com/install-linux-on-a-macbook-air#configure-disk-encryption
- luks-encrypted disk
- lvm managed root and swap

After powering back on after hibernate, no system state is restored. Nothing relevant seems to be logged.

This appears to be a timing issue, in that in [stage-1-init.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh) the resume device is checked immediately after updating udev and lvm, while later steps sleep and retry to await the device.

Confirmed by:
- booting into debug1devices mode. By the time I can type the resume command being executed, it succeeds.

On that hunch, I added this to my configuration.nix:

```
boot.initrd.postDeviceCommands = "sleep 5";
```

And I now can resume without problems. I'm not familiar enough with udev or lvm to provide an alternative, but it would be great to have the stage-1-init script support this setup without hacks like the above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8803
