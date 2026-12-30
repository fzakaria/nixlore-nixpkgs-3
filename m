From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs2btrfs: 20250616 -> 20260810
Date: Wed, 30 Dec 2026 08:53:29 +0000
Message-ID: <609343.patch.68b871fea41c@nixpkgs.nixlore.dev>
In-Reply-To: <609343@nixpkgs.nixlore.dev>
References: <609343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609343/commits/68b871fea41cb2420f1039fae8ca1d4a517961c8
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfs2btrfs/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntfs2btrfs/package.nix b/pkgs/by-name/nt/ntfs2btrfs/package.nix
index 730eb51e9912..51c0a02e5805 100644
--- a/pkgs/by-name/nt/ntfs2btrfs/package.nix
+++ b/pkgs/by-name/nt/ntfs2btrfs/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
 
   cmake,
+  ninja,
   pkg-config,
 
   fmt,
@@ -15,17 +17,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntfs2btrfs";
-  version = "20250616";
+  version = "20260810";
 
   src = fetchFromGitHub {
     owner = "maharmstone";
     repo = "ntfs2btrfs";
     tag = finalAttrs.version;
-    hash = "sha256-hRPidvpBVm42Rg+acwHQ6b8WHGMPbE6SHwlrQrB+fD8=";
+    hash = "sha256-A+SEfiUsuaOXciBXpDxla7JRf3SU7ywDrPMHPLZrEC4=";
   };
+  patches = [
+    (fetchpatch2 {
+      name = "fix-ntfs-timestamps-order.patch";
+      url = "https://github.com/maharmstone/ntfs2btrfs/commit/ec9a40a2b6c3c7498c74c2435e8c6780d9588f99.patch?full_index=1";
+      hash = "sha256-+nGX6YBCVEQfFK5Kic5hwcyqIjR8isijw7ylYmdB2Wk=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
   ];
 
