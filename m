From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statsd: 0.7.2 -> 0.8.0
Date: Thu, 20 Oct 2016 21:36:50 +0000
Message-ID: <19740.patch.2bc237ebe24f@nixpkgs.nixlore.dev>
In-Reply-To: <19740@nixpkgs.nixlore.dev>
References: <19740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19740/commits/2bc237ebe24fe64eb5c3b2f42d23c5d77242007c
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/networking/statsd/node-packages.nix | 110 ++++++++++++------
 pkgs/top-level/all-packages.nix               |   4 +-
 2 files changed, 77 insertions(+), 37 deletions(-)

diff --git a/pkgs/tools/networking/statsd/node-packages.nix b/pkgs/tools/networking/statsd/node-packages.nix
index 6cf9e8478d78..fd196c249ae1 100644
--- a/pkgs/tools/networking/statsd/node-packages.nix
+++ b/pkgs/tools/networking/statsd/node-packages.nix
@@ -8,7 +8,7 @@
     version = "1.3.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/commander/-/commander-1.3.1.tgz";
+      url = "https://registry.npmjs.org/commander/-/commander-1.3.1.tgz";
       name = "commander-1.3.1.tgz";
       sha1 = "02443e02db96f4b32b674225451abb6e9510000e";
     };
@@ -28,7 +28,7 @@
     version = "0.0.7";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/connection-parse/-/connection-parse-0.0.7.tgz";
+      url = "https://registry.npmjs.org/connection-parse/-/connection-parse-0.0.7.tgz";
       name = "connection-parse-0.0.7.tgz";
       sha1 = "18e7318aab06a699267372b10c5226d25a1c9a69";
     };
@@ -40,16 +40,35 @@
     os = [ ];
     cpu = [ ];
   };
-  by-spec."hashring"."1.0.1" =
-    self.by-version."hashring"."1.0.1";
-  by-version."hashring"."1.0.1" = self.buildNodePackage {
-    name = "hashring-1.0.1";
-    version = "1.0.1";
+  by-spec."generic-pool"."2.2.0" =
+    self.by-version."generic-pool"."2.2.0";
+  by-version."generic-pool"."2.2.0" = self.buildNodePackage {
+    name = "generic-pool-2.2.0";
+    version = "2.2.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/hashring/-/hashring-1.0.1.tgz";
-      name = "hashring-1.0.1.tgz";
-      sha1 = "b6a7b8c675a0c715ac0d0071786eb241a28d0a7c";
+      url = "https://registry.npmjs.org/generic-pool/-/generic-pool-2.2.0.tgz";
+      name = "generic-pool-2.2.0.tgz";
+      sha1 = "8b465c1a7588ea9dd2bb133bda0bb66bfef8a63e";
+    };
+    deps = {
+    };
+    optionalDependencies = {
+    };
+    peerDependencies = [];
+    os = [ ];
+    cpu = [ ];
+  };
+  by-spec."hashring"."3.2.0" =
+    self.by-version."hashring"."3.2.0";
+  by-version."hashring"."3.2.0" = self.buildNodePackage {
+    name = "hashring-3.2.0";
+    version = "3.2.0";
+    bin = false;
+    src = fetchurl {
+      url = "https://registry.npmjs.org/hashring/-/hashring-3.2.0.tgz";
+      name = "hashring-3.2.0.tgz";
+      sha1 = "fda4efde8aa22cdb97fb1d2a65e88401e1c144ce";
     };
     deps = {
       "connection-parse-0.0.7" = self.by-version."connection-parse"."0.0.7";
@@ -68,7 +87,7 @@
     version = "0.1.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/keypress/-/keypress-0.1.0.tgz";
+      url = "https://registry.npmjs.org/keypress/-/keypress-0.1.0.tgz";
       name = "keypress-0.1.0.tgz";
       sha1 = "4a3188d4291b66b4f65edb99f806aa9ae293592a";
     };
@@ -80,16 +99,36 @@
     os = [ ];
     cpu = [ ];
   };
-  by-spec."node-syslog"."1.1.7" =
-    self.by-version."node-syslog"."1.1.7";
-  by-version."node-syslog"."1.1.7" = self.buildNodePackage {
-    name = "node-syslog-1.1.7";
-    version = "1.1.7";
+  by-spec."modern-syslog"."1.1.2" =
+    self.by-version."modern-syslog"."1.1.2";
+  by-version."modern-syslog"."1.1.2" = self.buildNodePackage {
+    name = "modern-syslog-1.1.2";
+    version = "1.1.2";
+    bin = false;
+    src = fetchurl {
+      url = "https://registry.npmjs.org/modern-syslog/-/modern-syslog-1.1.2.tgz";
+      name = "modern-syslog-1.1.2.tgz";
+      sha1 = "f1fa58899f3f452d788f1573401212a4ef898de5";
+    };
+    deps = {
+      "nan-2.4.0" = self.by-version."nan"."2.4.0";
+    };
+    optionalDependencies = {
+    };
+    peerDependencies = [];
+    os = [ "!win32" ];
+    cpu = [ ];
+  };
+  by-spec."nan"."^2.0.5" =
+    self.by-version."nan"."2.4.0";
+  by-version."nan"."2.4.0" = self.buildNodePackage {
+    name = "nan-2.4.0";
+    version = "2.4.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/node-syslog/-/node-syslog-1.1.7.tgz";
-      name = "node-syslog-1.1.7.tgz";
-      sha1 = "f2b1dfce095c39f5a6d056659862ca134a08a4cb";
+      url = "https://registry.npmjs.org/nan/-/nan-2.4.0.tgz";
+      name = "nan-2.4.0.tgz";
+      sha1 = "fb3c59d45fe4effe215f0b890f8adf6eb32d2232";
     };
     deps = {
     };
@@ -106,7 +145,7 @@
     version = "2.2.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/sequence/-/sequence-2.2.1.tgz";
+      url = "https://registry.npmjs.org/sequence/-/sequence-2.2.1.tgz";
       name = "sequence-2.2.1.tgz";
       sha1 = "7f5617895d44351c0a047e764467690490a16b03";
     };
@@ -125,7 +164,7 @@
     version = "0.0.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/simple-lru-cache/-/simple-lru-cache-0.0.2.tgz";
+      url = "https://registry.npmjs.org/simple-lru-cache/-/simple-lru-cache-0.0.2.tgz";
       name = "simple-lru-cache-0.0.2.tgz";
       sha1 = "d59cc3a193c1a5d0320f84ee732f6e4713e511dd";
     };
@@ -144,7 +183,7 @@
     version = "0.2.3";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/stackdriver-statsd-backend/-/stackdriver-statsd-backend-0.2.3.tgz";
+      url = "https://registry.npmjs.org/stackdriver-statsd-backend/-/stackdriver-statsd-backend-0.2.3.tgz";
       name = "stackdriver-statsd-backend-0.2.3.tgz";
       sha1 = "6ffead71e5655d4d787c39da8d1c9eaaa59c91d7";
     };
@@ -158,28 +197,29 @@
   };
   "stackdriver-statsd-backend" = self.by-version."stackdriver-statsd-backend"."0.2.3";
   by-spec."statsd"."*" =
-    self.by-version."statsd"."0.7.2";
-  by-version."statsd"."0.7.2" = self.buildNodePackage {
-    name = "statsd-0.7.2";
-    version = "0.7.2";
+    self.by-version."statsd"."0.8.0";
+  by-version."statsd"."0.8.0" = self.buildNodePackage {
+    name = "statsd-0.8.0";
+    version = "0.8.0";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/statsd/-/statsd-0.7.2.tgz";
-      name = "statsd-0.7.2.tgz";
-      sha1 = "88901c5f30fa51da5fa3520468c94d7992ef576e";
+      url = "https://registry.npmjs.org/statsd/-/statsd-0.8.0.tgz";
+      name = "statsd-0.8.0.tgz";
+      sha1 = "92041479e174a214df7147f2fab1348af0839052";
     };
     deps = {
+      "generic-pool-2.2.0" = self.by-version."generic-pool"."2.2.0";
     };
     optionalDependencies = {
-      "node-syslog-1.1.7" = self.by-version."node-syslog"."1.1.7";
-      "hashring-1.0.1" = self.by-version."hashring"."1.0.1";
+      "modern-syslog-1.1.2" = self.by-version."modern-syslog"."1.1.2";
+      "hashring-3.2.0" = self.by-version."hashring"."3.2.0";
       "winser-0.1.6" = self.by-version."winser"."0.1.6";
     };
     peerDependencies = [];
     os = [ ];
     cpu = [ ];
   };
-  "statsd" = self.by-version."statsd"."0.7.2";
+  "statsd" = self.by-version."statsd"."0.8.0";
   by-spec."statsd-influxdb-backend"."*" =
     self.by-version."statsd-influxdb-backend"."0.6.0";
   by-version."statsd-influxdb-backend"."0.6.0" = self.buildNodePackage {
@@ -187,7 +227,7 @@
     version = "0.6.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/statsd-influxdb-backend/-/statsd-influxdb-backend-0.6.0.tgz";
+      url = "https://registry.npmjs.org/statsd-influxdb-backend/-/statsd-influxdb-backend-0.6.0.tgz";
       name = "statsd-influxdb-backend-0.6.0.tgz";
       sha1 = "25fb83cf0b3af923dfc7d506eb1208def8790d78";
     };
@@ -207,7 +247,7 @@
     version = "0.1.7";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/statsd-librato-backend/-/statsd-librato-backend-0.1.7.tgz";
+      url = "https://registry.npmjs.org/statsd-librato-backend/-/statsd-librato-backend-0.1.7.tgz";
       name = "statsd-librato-backend-0.1.7.tgz";
       sha1 = "270dc406481c0e6a6f4e72957681a73015f478f6";
     };
@@ -227,7 +267,7 @@
     version = "0.1.6";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/winser/-/winser-0.1.6.tgz";
+      url = "https://registry.npmjs.org/winser/-/winser-0.1.6.tgz";
       name = "winser-0.1.6.tgz";
       sha1 = "08663dc32878a12bbce162d840da5097b48466c9";
     };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10cb40df3bf1..cff81f16d53d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3687,7 +3687,7 @@ in
   sshuttle = callPackage ../tools/security/sshuttle { };
 
   ssldump = callPackage ../tools/networking/ssldump { };
-  
+
   sstp = callPackage ../tools/networking/sstp {};
 
   sudo = callPackage ../tools/security/sudo { };
@@ -14433,7 +14433,7 @@ in
   stella = callPackage ../misc/emulators/stella { };
 
   statsd = callPackage ../tools/networking/statsd {
-    nodejs = nodejs-0_10;
+    nodejs = nodejs-4_x;
   };
 
   linuxstopmotion = callPackage ../applications/video/linuxstopmotion { };
