From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchpatch with GitHub changed hashes
Date: Sun, 23 Apr 2017 15:45:35 +0000
Message-ID: <25154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25154
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you try to build something that uses `fetchpatch` to get patches from GitHub commits, the hash is different from what it used to be.

### Steps to reproduce

1. Try to build `octoprint-plugins.m33-fio` (you can force re-building the patch by changing one symbol in its `sha256` sum;
2. Observe completely different checksum.

Notice that for example `pcsxr` which gets patches from Debian doesn't suffer from this; the problem seems to be GitHub-specific.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

Tested also on `gpodder`. Example error:
```
output path ‘/nix/store/d5r4j5vgybgmnw4drsiqzwlgpbsbssfl-Fix-soundcloud-feeds.patch’ has sha256 hash ‘0jvk64ga1p2ik0ra8b4qzz5ybyw9clrfli7wd993y9rndjki0jj8’ when ‘0xkl1wnp46546jrzsnb9p0yj23776byg3nvsqwbblhqbsfipl48w’ was expected
```
Not sure if it's another source of nondeterminism or maybe d550c9071206013cb90ee9317080db82e286f69b is the reason (then we need to determine what hashes broke and fix them).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25154
