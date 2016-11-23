From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Reduce closure size of installer images
Date: Wed, 23 Nov 2016 03:27:45 +0000
Message-ID: <20641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20641
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In a minimal NixOS ISO installer environment I noticed some packages like X11 libraries which I felt were not needed and digged deeper.

The base installer profile includes `dar` in the system path which depends on gnupg which depends on `pinentry`, `gtk2`, `openldap`… I don't think this is a generally used tool and therefore propose to remove it.

But these were not all X11 dependencies. `w3m` was included twice, with X11 (from the base installer profile) and without (from `services.nixosManual`). But `w3m-nox` depended on `imlib2` which again depended on X11 libraries. Therefore a new `imlib2-nox` was introduced. The minimal installer is now free of X11 libs!

Both the sizes of the kernel and the squashfs for the ISO and netboot images were reduced by about 20-25% by using XZ instead of gzip for compression. Disabling sound support also saved a few megabytes.

###### Stats for `iso_minimal.x86_64-linux`

 * master: 390MB
 * this PR: 309MB

###### Discussion & future work

 * Split linux-firmware-nonfree into categories and only include essential ones (~ 157M total)
 * Maybe put some non-essential kernel modules into own store paths or outputs? (~ 69M total)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20641
base-commit: 38d77bc86b83f01ef6cd91fa4b6090f5373bc692
