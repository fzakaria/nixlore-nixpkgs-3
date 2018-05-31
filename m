From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 16:36:05 +0000
Message-ID: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This gets rid of some of the Musl specific stuff that was being pulled indirectly from NetBSD sources. Libbsd is also replaced with NetBSD compat. More testing is still needed.


This gets our BSD derivations directly from the upstream NetBSD CVS tree. Previously we were relying on "Linux"ized derivations of BSD sources (slightly modified versions of the original BSD sources). There are basically two things this changes:

- Replace libbsd with NetBSD compat. The Freedesktop project maintains libbsd but they only support it on Linux platforms. libbsd works great for Linux but unfortunately lacks feature detection & requires heavy patching for macOS or really anything else that's not GNU/Linux. NetBSD compat does proper feature detection so should work almost anywhere. (https://github.com/NetBSD/src/tree/trunk/tools/compat)
- Replace musl-* stuff with direct NetBSD derivation. These are all derived from NetBSD sources originally but we were relying on Alpine Linux's version of them. Moving to upstream should be more reliable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41320
base-commit: 3c1ee736df3b3013cf77ec4676441c7364d312f9
