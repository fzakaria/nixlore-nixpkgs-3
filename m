From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openafs: Patch for Linux kernel 7.4
Date: Tue, 29 Dec 2026 06:45:06 +0000
Message-ID: <608827.patch.5c445b1dba66@nixpkgs.nixlore.dev>
In-Reply-To: <608827@nixpkgs.nixlore.dev>
References: <608827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608827/commits/5c445b1dba662010e1e10633a1c1020ac835a669
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/module.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 9a27ad87cc77..0ba18bc707a0 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   which,
   autoconf,
   automake,
@@ -26,6 +27,15 @@ stdenv.mkDerivation {
   version = "${version}-${kernel.modDirVersion}";
   inherit src;
 
+  patches = [
+    # linux: Use const struct mnt_idmap for inode_ops
+    (fetchpatch {
+      url = "https://gerrit.openafs.org/changes/17320/revisions/b8f9432457b74501689bad5f9f41b68ad7372ac2/patch";
+      decode = "base64 -d";
+      hash = "sha256-5qlJoFmqwS497Fk5/2PJbL+BVrjAOBHsn9jlKPEV4OI=";
+    })
+  ];
+
   __structuredAttrs = true;
   strictDeps = true;
 
