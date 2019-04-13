From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 13 Apr 2019 20:17:57 +0000
Message-ID: <56040.c482878657@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-482878657
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured it. So, it is not related specifically to the 18.09 -> 19.03 upgrade, it can happen with any upgrade of NixOS that upgrades the kernel.

`modprobe` is looking for kernel modules in two places:

1. `/run/current-system/kernel-modules/lib/modules/$(uname -r)`
2. `/run/booted-system/kernel-modules/lib/modules/$(uname -r)`

If your `booted-system` did not have wireguard (or any other kernel module actually) enabled, you changed the configuration _and_ the kernel version remained the same, `modprobe` will find the new module in location 1 and load it. But if the kernel gets upgraded later, location 1 will no longer work due to the kernel version mismatch, and location 2 will not work either, so you have to reboot.
