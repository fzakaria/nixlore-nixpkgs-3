From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Login with installed kcachegrind makes kde fail on openSUSE.
Date: Thu, 03 Mar 2016 10:03:53 +0000
Message-ID: <13635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13635
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux  3.16.7-32-desktop #1 SMP PREEMPT Wed Jan 20 14:05:33 UTC 2016 (d4df98a) x86_64 x86_64 x86_64 GNU/Linux
- System: openSUSE 13.2 (Harlequin) (x86_64)
- Nix version: 1.11.1
- Nixpkgs version: "16.03pre76763.be0abb3"
## Problem

I install kcachegrind on openSUSE via `nix-env -i kcachegrind`. The program works properly, but when I log out of the system and log back in, only the error message **Could not find requested component: folderview** pops up and the kde environment is unusable.
## Possible root cause:

It seems that installing kcachegrind also places `kde4-config`, `kde4`, `kdeinit4`, .. into the `user-profile/bin` and thus leads to the non-system kde binaries being loaded on startup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13635
