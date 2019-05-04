From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copyKernels should be enabled with ZFS or else grub can break
Date: Sat, 04 May 2019 00:54:58 +0000
Message-ID: <60902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60902
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an "oh shi" moment recently where every entry in my grub boot menu failed to load and I couldn't boot into nixos, only getting this message:

```
Error: external pointer tables not supported
Error: you need to load the kernel first.
```

after perusing the old nix-dev mailing list I ran into a message from 2017 by @spinus where he ran into the same issue with ZFS.

 I ended up fixing it by booting with a usb-stick and re-installing with `boot.loader.grub.copyKernels = true`

A response by @CMCDragonkai explains:

```
Hey glad you solvee it. So the problem was that you were using Grub to
directly access ZFS root drive to get the kernel, but Nixos uses lots
of hardlinks and Grub has a problem reading that. So the kernel is now
copied to /boot. That's actually how it's done in gummiboot and
probably other bootloaders.
```

Not sure how common this edgecase is but it's terrible when you hit it. Perhaps this option can be turned on when using ZFS?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60902
