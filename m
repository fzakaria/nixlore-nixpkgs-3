From: "jkarni" <jkarni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wifi issues with NixOS USB installation on new XPS 13 7390 (mid 2019)
Date: Thu, 26 Sep 2019 20:34:51 +0000
Message-ID: <69583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69583
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot connect to WiFI after booting into 20.03 unstable (nixos-20.03pre193829.f0fec244ca3) image.

**To Reproduce**
Steps to reproduce the behavior:
1. Create 20.03 USB
2. Boot into it
3. Run `iwconfig`

Result: `lo no wireless extensions`. Trying to use `wpa_supplicant` as suggested in the guide of course doesn't work

**Expected behavior**
I expect other interfaces besides `lo`, and for `wpa_supplicant to work.

**Additional context**
`ifconfig`/`ip addr show` also only shows loopback. `dmesg | grep wifi` is empty.

Now, 20.03 isn't released yet, so why use it? Well, 19.03 (and 18.03) *don't boot at all*. I don't even get to the GRUB screen - when I select the USB to boot from, I just see the Dell screen forever. This is fairly new hardware (the new XPS 13, with Comet Lake and Killer Wi-Fi 6 AX1650) so I thought I'd try fairly new *software*, and that got me to at least boot.

It seems (from the [discussion on the Arch linux forum](https://bbs.archlinux.org/viewtopic.php?id=247705)) that I should use a kernel >= 5.2.2, but I don't really know how to do that - the way I know of updating the kernel (`boot.kernelPackages`) requires internet. I guess I could try building my own ISO image with that kernel, but the only *other* computer I currently have access to is not going to handle a nixpkgs install.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69583
