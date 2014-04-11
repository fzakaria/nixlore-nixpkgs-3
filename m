From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bugfix: Don't preserve hard links in the initrd.
Date: Fri, 11 Apr 2014 19:04:42 +0000
Message-ID: <2210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2210
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug that stopped my system from booting but the trade-off is that my compressed initrd grows from 6.5M to 6.7M.

The story:

My system stopped booting after a recent nixos-rebuild, with btrfs complaining that a shared library (libz.so.1) had zero length.  When I unpack the initrd with cpio, I indeed see a zero-length file, but libz.so, which I guess it's meant to be hard-linked to, seems fine.  Perhaps if I had passed the right argument to my cpio unpacking command, the hard link would have been recovered, but the point is that the Linux kernel's cpio also seems to see a zero-length file.

A brief web search showed some mention of the initrd format not allowing hard links, but I did not dig too deeply.

James

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2210
base-commit: e2bc9a3d14d08ddfaeb08b02065a6adb026e7582
