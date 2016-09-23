From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Having a swap file delays boot by 20 seconds
Date: Fri, 23 Sep 2016 19:55:38 +0000
Message-ID: <18891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18891
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If a configured swapDevice is a file (instead of a partition), NixOS stage-1 waits for the device for up to 20 seconds, then times out and continues the boot:

```
$ journalctl -b
[...]
Sep 23 21:28:32 whitetip stage-1-init: waiting for device /var/swapfile to appear.......................
```

(Each '.' after the first three represents one second. In total it waits 20 seconds.)

I think the problem is related to resumeDevices, which, unless configured by the user, defaults to using swapDevice as resume device. And, AFAICT, dealing with resume devices is done before the root filesystem is mounted. So it is obvious that a swapfile in the rootfs isn't found.
### Steps to reproduce

```
  swapDevices = [
    { device = "/var/swapfile";
      size = 8192; # MiB
    }
  ];
```

Reboot and see `stage-1-init: waiting for device /var/swapfile to appear...` for 20 seconds.
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18891
