From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsecurity: Kernel version mismatch
Date: Fri, 01 Aug 2014 12:49:45 +0000
Message-ID: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I was trying out the grsecurity module and found that there is a mismatch in the kernel version and the grsecurity patch version. That is the case for both the stable, and testing(unstable) version. The problem also exists in the `release-14.04` branch.

stable: [kernel 3.14.14](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-3.14.nix#L4), but [grsecurity patch 3.14.10](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/patches.nix#L63)

testing: [kernel 3.15.7](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-3.14.nix#L4), but [grsecurity patch 3.15.3](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/patches.nix#L70)

That mismatch triggers the assertion in the [grsecurity package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/grsecurity/default.nix#L25).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3427
