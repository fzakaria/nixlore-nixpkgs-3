From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hfsprogs: 332.25 -> 540.1.linux3
Date: Fri, 17 Jan 2020 05:16:17 +0000
Message-ID: <77867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77867
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is what most distributions ship for `hfsprogs`,
significantly newer than 332.25 (10.4.11[1], 2005) but only
about half as old (first appears in 10.7[2], 2011).

The newer tools drop support for `mkfs.hfs` (creating an HFS partition)
however they retain the ability to check both HFS and HFS+.

This seems like a small cost, and can be addressed by either reviving
the 332.25 variant or using hfsutils[3][4].  Coming soon, maybe? :D

It seems HFS drives and images are already unsupported and have been
for quite some time, so while it is unfortunate to drop support
the filesystem creators Apple apparently are very done with it:

"With the introduction of Mac OS X 10.6, Apple dropped support for
formatting or writing HFS disks and images, which remain supported as
read-only volumes.  Starting with macOS 10.15, HFS disks can no longer
be read. "[5]

[1] https://opensource.apple.com/release/mac-os-x-10411x86.html
[2] https://opensource.apple.com/release/mac-os-x-107.html
[3] https://www.mars.org/home/rob/proj/hfs/
[4] https://packages.debian.org/source/sid/hfsutils (for patches)
[5] https://en.wikipedia.org/wiki/Hierarchical_File_System

-----

Previously:

* hfsprogs was dropped before and restored:
  * restored: 4602e611fa0b6c1b35109a5e41f093d2f12a2fe1
  * dropped: 6c182dd14dea6a68dd80e780c763b76dfceae0a2

Also:

Added hfsutils in PR #77866 .  :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77867
base-commit: 39700a65ef75e473f46270e07238cabff0462631
