From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Sun, 09 Dec 2018 21:31:23 +0000
Message-ID: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure this is the correct repo. Will refile if needed, just let me know.

The wiki at https://nixos.wiki/wiki/NixOS_on_ARM links to http://nixos-arm.dezgeg.me/installer maintained by @dezgeg , and the armv7l image is affected by https://github.com/NixOS/nix/issues/2393 , meaning that it gets wedged and you cannot upgrade.

(Aside: The aarch64 image has nix 2.1.1, which is unaffected, but the disk image does not match the checksum in SHA256SUMS.)

### Steps to reproduce

Download https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/sd-image-armv7l-linux.img , `dd` it to a micro sd and stick it in a pi 3b. Most invocations of `nix` will hit something that wants an `xz` archive, and from there it's impossible to proceed due to the linked bug above.

### Workaround

It is possible (if you have a day or so) to get a bootstrap toolchain from outside nix, install it, build nix and all its dependencies by hand, and then try to use an external nix to fix the nixos install. I have attached my notes to this issue: [upgrade-nix.txt](https://github.com/NixOS/nixpkgs/files/2661012/upgrade-nix.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51798
