From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] partclone: add support for various filesystems
Date: Tue, 17 Apr 2018 17:00:06 +0000
Message-ID: <39080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39080
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for ext2/3/4, fat, hfs+, minix, nilfs, ntfs, and xfs

Closes #39079

###### Motivation for this change

As it stands, the partclone package does not provide support for efficient cloning of filesystems; The partclone.[fs_type] symbolic links are missing. This means that cloning is limited to `partclone.dd`, a bit-identical copy.

In contrast, this change adds support for *some* of the supported filesystems, allowing `partclone` to perform efficient cloning of said filesystems.

###### Missing filesystems

The following filesystems are not in this change because I was unable to get the configure script to detect the dependencies.

- reiserfs
- ufs
- vmsf
- jsf

In addition, I did not add FUSE support.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - [ ] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39080
base-commit: 10f02ad446d8c452ddd9c4c0314cef4eca11b782
