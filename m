From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] sanoid: add options for frequent snapshots of datasets
Date: Sat, 02 Jan 2027 14:11:48 +0000
Message-ID: <610635.patch.c02b3fa3fea5@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/c02b3fa3fea5c13d38c32852bdb710005d9e7089
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Wolsieffer <benwolsieffer@gmail.com>
---
 nixos/modules/services/backup/sanoid.nix | 15 +++++++++++++++
 nixos/tests/sanoid.nix                   |  2 ++
 2 files changed, 17 insertions(+)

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
diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index e42fd54dfd82..7b6584bb9097 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -34,6 +34,8 @@ in
         services.sanoid = {
           enable = true;
           templates.test = {
+            frequent_period = 15;
+            frequently = 2;
             hourly = 12;
             daily = 1;
             monthly = 1;
