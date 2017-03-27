From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LUKS single-password unlock
Date: Mon, 27 Mar 2017 13:41:04 +0000
Message-ID: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the ways to achieve a single password unlock for multiple LUKs encrypted drives is to use a randomly generated keyfile, which is set as a key for each encrypted drive, then encrypt the key itself into an image file, that has to unlocked and mounted prior to unlocking all subsequent drives at stage-1 boot.

I achieved this before using `boot.initrd.luks.devices` with the first submodule set to keyfile image, and subsequent submodules `keyFile` parameter set to the mounted unlocked keyfile.

Since I have upgraded to release-17.03, it still works, but I'm seeing some weird messages on the stage 1 console.

```
# this happens twice
Waiting 10 seconds for key file /dev/mapper/luks-key-encrypted to appear .....
...
Enter passphrase for /luks-key.img
...
# this happens 3 times
killall: cryptsetup: no process killed
```

Here is the relevant configuration:

```
boot.initrd.luks.devices = [ 
    { device = "/luks-key.img"; name = "luks-key-encrypted"; keyFile = null; } 
    { device = "/dev/disk/by-id/ata..."; name = "main-1"; keyFile = "/dev/mapper/luks-key-encrypted"; } 
];
```

Has something changed in the stage 1 luks booting script so that the device list gets unlocked out of order?

Previously stage 1 will first try to unlock the first submodule, and only then try the next devices, but if there's the `Waiting 10 seconds...` messages, then that seems like it's trying the other devices before finding my keyfile device.

I am also perplexed by the `killall: cryptsetup: no process killed` message.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24386
