From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Unprivileged overlayfs mounts kernel patch from ubuntu
Date: Fri, 25 Sep 2015 21:56:50 +0000
Message-ID: <10067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10067
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to create overlayfs mounts by unprivileged containers (i.e.
in user and mount namespace). It's super-useful for containers.

The patch is trivial as I understand from the patch description it
does not have security implications (on top of what user namespaces
already have). And it's enabled in ubuntu long time ago. Here is a proof:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1357025

---

Sorry, I don't usually contribute kernel patches, so I'm not sure how to choose right kernel versions for the patch. I believe it works as long as overlayfs is in the kernel (which is >= 3.18 for mainline kernel).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10067
base-commit: 4f798100d82d346c6983c68969cb449ad1c53bac
