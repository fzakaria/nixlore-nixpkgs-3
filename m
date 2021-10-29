From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanoid: add options for frequent snapshots of datasets
Date: Fri, 29 Oct 2021 23:56:42 +0000
Message-ID: <143781.patch.e917eee1dff4@nixpkgs.nixlore.dev>
In-Reply-To: <143781@nixpkgs.nixlore.dev>
References: <143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143781/commits/e917eee1dff44c69a243280f51433c3eb7965870
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Wolsieffer <benwolsieffer@gmail.com>
---
 nixos/modules/services/backup/sanoid.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index ff033e0e2a94..1f247324e99b 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -22,6 +22,21 @@ let
     };
 
   commonOptions = {
+    frequent_period = lib.mkOption {
+      description = ''
+        Period in minutes for frequent snapshots,
+        {option}`services.sanoid.interval` should be less than or equal to this.
+      '';
+      type = with lib.types; nullOr (ints.between 1 59);
+      default = null;
+    };
+
+    frequently = lib.mkOption {
+      description = "Number of frequent snapshots.";
+      type = with lib.types; nullOr ints.unsigned;
+      default = null;
+    };
+
     hourly = lib.mkOption {
       description = "Number of hourly snapshots.";
       type = with lib.types; nullOr ints.unsigned;
