From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZSWAP is not available in the nix kernels
Date: Thu, 10 Dec 2015 10:39:41 +0000
Message-ID: <11596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11596
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `zswap.enabled=1` for the kernel command line:

```
cat /proc/cmdline
initrd=... zswap.enabled=1
```

But `echo 1 > /sys/module/zswap/parameters/enabled` doesn't work. There's no zwap module.

Then I looked for the kernel config: `cat /proc/config.gz | gunzip | grep ZSWAP` nothing.

ZSWAP should be available by 3.18.24 (the kernel I'm running), so any reason why zswap wasn't compiled into the kernel?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11596
