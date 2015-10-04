From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Include ZFS commands in PATH for ZFS storagedriver
Date: Sun, 04 Oct 2015 06:03:55 +0000
Message-ID: <10223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10223
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docker ZFS storagedriver relies on the zfs command which is not part of a typical path.  This causes docker to eventually fail if using the ZFS storage driver because it cannot create the ZFS file systems.

This commit adds pkgs.zfs to the systemd docker path if ZFS is set as the storagedriver for docker.

This will resolve https://github.com/NixOS/nixpkgs/issues/10127

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10223
base-commit: cac0d87d98841bdd028e0ec55936632cc680e179
