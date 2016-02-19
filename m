From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure: package qemu 2.2.0 to fix VHD creation
Date: Fri, 19 Feb 2016 05:10:58 +0000
Message-ID: <13114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13114
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to: [(issue) NixOS Azure image](https://github.com/NixOS/nixpkgs/issues/3986):
1. (Re-)package `qemu-2.2.0` temporarily. Due to a [bug in qemu](https://bugs.launchpad.net/qemu/+bug/1490611), Azure images need to be built with an older version of qemu. I was hoping that this could be fixed and we could get a new bugfix release of `qemu`, but it seems this has been discussed in one form or another for ~2 months already.
2. Use `fixed` subformat for VHDs. This is required for VHDs to be usable in Azure.

The goal is to enable building Azure-compatible VHDs from `master` (and hopefully soon `nixos-unstable`) without needing a separate fork.

Not sure whether:
1. ... this sort of a change is acceptable, in general. It's a somewhat service-specific fix, but the fix also _only impacts_ scenarios which require the fix.
2. ... the location of the `qemu-2.2.0` patch is okay. (If not, where is a more appropriate place in the file tree?)

cc: @Phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13114
base-commit: 412dd80149e837ef89171f1fe0f0423e3b72aa21
