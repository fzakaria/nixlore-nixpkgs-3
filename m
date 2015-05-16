From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Encrypted root filesystem regression
Date: Sat, 16 May 2015 21:55:58 +0000
Message-ID: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After I updated my system to nixpkgs master ef66f1536dcfd9a78757436807de98be31e6cb48, I can no longer boot due to an error related to the encrypted root. The error from the initrd is:

```
Cannot initialize device-mapper. Is dm_mod kernel module loaded?
starting device mapper and LVM...
Unknown device, --name=, --path=, or absolute path in /dev/ or /sys expected.
waiting for device /dev/mapper/enc-root to appear................
```

The related part of my system configuration is:

```
  fileSystems."/" =
    { device = "/dev/mapper/enc-root";
      fsType = "ext4";
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7859
