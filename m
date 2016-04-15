From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 11:51:05 +0000
Message-ID: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 4d200538 made a common condition where the mnt/nix directory would appear in the overlayfs, an rmdir in the `postMount` hook would then fail during a `runAsRoot` layer.

Fixes #14710.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14720
base-commit: 5af369b338ae20dbd9812913c27bd374b71b64c8
