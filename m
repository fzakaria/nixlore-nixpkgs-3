From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes for X server to run in tty1 with various display managers
Date: Thu, 05 Mar 2015 14:52:20 +0000
Message-ID: <6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6678
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix `services.xserver.tty` for lightdm. Tried to fix KDM but though it now can run in tty1, for some reason it fails to login on it (it's good with tty7). GDM doesn't run for me at all, so I haven't tried to fix it.

Also this removes `-ac` and `-terminate` options for X server by default -- I don't have any idea why they were added, but it would be nice to hear maintainer's comments. @edolstra ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6678
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
