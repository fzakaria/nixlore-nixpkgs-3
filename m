From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several packages have sbin folders
Date: Thu, 24 Dec 2015 19:32:14 +0000
Message-ID: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding was that nix rejected the `bin`/`sbin` distinction and we avoided having `sbin` folders in our outputs.

At the same time, I see that at least the following packages have nontrivial `sbin` output folders:
- `iptables`
- `iproute`
- `ebtables`
- `lvm2`
- `udev`
- probably several more

And that we have workarounds like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libvirt/default.nix#L27 in place to deal with that fact.

Questions:
- Are those packages supposed to have `sbin` output folders? Is the exception policy described somewhere?
- What mechanism is suppressing [this script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/move-sbin.sh) in [`iptables`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/iptables/default.nix), for example?
- It looks like at least for `ebtables`, the `sbin` was intentional: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/ebtables/default.nix#L13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11939
