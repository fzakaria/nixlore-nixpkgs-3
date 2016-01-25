From: "Slawomir Gonet" <slawek@otwiera.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sanoid: implementing PR review notes.
Date: Mon, 25 Jan 2016 15:59:39 +0000
Message-ID: <12609.patch.c479db9b499b@nixpkgs.nixlore.dev>
In-Reply-To: <12609@nixpkgs.nixlore.dev>
References: <12609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12609/commits/c479db9b499bd948966953d370e31c7ff3b44953
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/sanoid.nix | 8 +-------
 pkgs/tools/backup/sanoid/default.nix     | 4 ++--
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index 411436657848..bc502bf3ddb8 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -26,13 +26,7 @@ in
 {
   options = {
     services.sanoid = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable periodic Sanoid runs.
-        '';
-      };
+      enable = mkEnableOption "Enable periodic Sanoid runs.";
 
       period = mkOption {
         type = types.str;
diff --git a/pkgs/tools/backup/sanoid/default.nix b/pkgs/tools/backup/sanoid/default.nix
index 4f72888d08fd..06b457ea0343 100644
--- a/pkgs/tools/backup/sanoid/default.nix
+++ b/pkgs/tools/backup/sanoid/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     install -m 755 sleepymutex $out/bin/sleepymutex
     install -m 755 syncoid $out/bin/syncoid
     install -m 644 sanoid.defaults.conf $out/etc/sanoid.defaults.conf
-    
+
     substituteInPlace $out/bin/findoid --replace '/sbin/zfs' ${zfs}/bin/zfs
     substituteInPlace $out/bin/findoid --replace '/usr/bin/perl' ${perl}/bin/perl
     substituteInPlace $out/bin/sanoid --replace '/sbin/zfs' ${zfs}/bin/zfs
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Policy-driven snapshot management and replication tools for ZFS.";
+    description = "Policy-driven snapshot management and replication tools for ZFS";
     homepage    = "http://www.openoid.net/products/";
     license     = stdenv.lib.licenses.gpl3;
     platforms   = stdenv.lib.platforms.linux;
