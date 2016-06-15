From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Wed, 15 Jun 2016 07:50:25 +0000
Message-ID: <15886.c226113808@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-226113808
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, I suppose I could do something like this to see what fs kernel modules are available:
```
$ ls $(nix-build -A linuxPackages.kernel)/lib/modules/*/kernel/fs/**/*.ko.xz | grep overlay
/nix/store/knbclla3rfx9w4m8k3l9kdipwg0qhkqb-linux-4.4.11/lib/modules/4.4.11/kernel/fs/overlayfs/overlay.ko.xz
```
My guess is that `mount` causes the appropriate kernel module to be loaded. I don't know if `mount` does that itself (perhaps by looking for a `<FSTYPE>.ko` ), or if the kernel does that in the respective syscall.
