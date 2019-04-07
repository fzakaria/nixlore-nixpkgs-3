From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] miniflux: do not send buildGoPackage, it is using buildGoModule now (#58110)
Date: Sun, 07 Apr 2019 06:34:47 +0000
Message-ID: <59098.patch.1f460d05c125@nixpkgs.nixlore.dev>
In-Reply-To: <59098@nixpkgs.nixlore.dev>
References: <59098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59098/commits/1f460d05c12503593611e732e133e4ed0f93b175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9a9699af002..1326f92c3cb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -937,7 +937,7 @@ in
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
 
   inherit (callPackages ../misc/logging/beats/6.x.nix {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   })
@@ -953,7 +953,7 @@ in
   packetbeat = packetbeat6;
 
   inherit (callPackages ../misc/logging/beats/5.x.nix {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   })
@@ -1742,7 +1742,7 @@ in
   mongodb-compass = callPackage ../tools/misc/mongodb-compass { };
 
   mongodb-tools = callPackage ../tools/misc/mongodb-tools {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   };
@@ -1829,7 +1829,7 @@ in
   bepasty = callPackage ../tools/misc/bepasty { };
 
   bettercap = callPackage ../tools/security/bettercap {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   };
@@ -4319,7 +4319,7 @@ in
   miredo = callPackage ../tools/networking/miredo { };
 
   mirrorbits = callPackage ../servers/mirrorbits {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   };
@@ -12678,7 +12678,7 @@ in
   };
 
   skydive = callPackage ../tools/networking/skydive {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   };
@@ -14002,10 +14002,7 @@ in
 
   mysql_jdbc = callPackage ../servers/sql/mysql/jdbc { };
 
-  miniflux = callPackage ../servers/miniflux {
-    # XXX: bettercap is failing with Go 1.12.
-    buildGoPackage = buildGo111Package;
-  };
+  miniflux = callPackage ../servers/miniflux { };
 
   nagios = callPackage ../servers/monitoring/nagios { };
 
@@ -14471,7 +14468,7 @@ in
   cifs-utils = callPackage ../os-specific/linux/cifs-utils { };
 
   cockroachdb = callPackage ../servers/sql/cockroachdb {
-    # XXX: bettercap is failing with Go 1.12. Error is related to cgo, an
+    # XXX: this is failing with Go 1.12. Error is related to cgo, an
     # update to this package might fix it.
     buildGoPackage = buildGo111Package;
   };
