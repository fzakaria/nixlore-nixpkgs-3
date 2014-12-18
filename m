From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable DRI3 in xorg-server
Date: Thu, 18 Dec 2014 06:46:36 +0000
Message-ID: <5381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5381
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TEST needed**. I tested on my NixOS Thinkpad with Optimus nvidia and intel
cards.  Testing in other architectures is needed.

This patch also improves the regular expressions that scan the build
configuration files to enable the building of a binary utility in
xf86-video-intel: intel-virtual-output. This utility is useful for some
Optimus laptops

DRI3 was added to xorg-server propagatedBuildInputs so now it's inherited
by several projects that can use it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5381
base-commit: 1036c66d43314af2b0449fed55b9e2a62a1573f9
