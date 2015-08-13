From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add oracle binary license
Date: Thu, 13 Aug 2015 13:10:02 +0000
Message-ID: <9234.patch.ab8615358f11@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234/commits/ab8615358f11daec7ddc7856dbfc71c1b1f87661
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Oracle Binary Code License Agreement for the Java SE Platform Products
and JavaFX" is the first example of a license that is managed by the new
"nixos/modules/misc/licenses.nix" module.
By default, the license is black-listed and it has to be accepted explicitly.

For nixos system wide evaluations the following can be added to the
nixos/configuration.nix file to accept the license:
  nixpkgs = {
    licenses = {
      oracleBinaryCodeLicenseForJava = "accept";
    };
  };

For user initiated evaluations by, e.g., "nix-env", for example the following
line can be added to "~/.nixpkgs/config.nix" to clear all black-listed licenses:
  blacklistedLicenses = [];
---
 lib/licenses.nix                |  5 +++++
 nixos/modules/misc/licenses.nix | 18 ++++++++++++++++++
 pkgs/stdenv/generic/default.nix |  2 +-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5769f9e49152..8dc91f0dc078 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -347,6 +347,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "OpenSSL License";
   };
 
+  oraclejavabcl = {
+    fullName = "Oracle Binary Code License Agreement for the Java SE Platform Products and JavaFX";
+    url = "http://www.oracle.com/technetwork/java/javase/terms/license/index.html";
+  };
+
   php301 = spdx {
     spdxId = "PHP-3.01";
     fullName = "PHP License v3.01";
diff --git a/nixos/modules/misc/licenses.nix b/nixos/modules/misc/licenses.nix
index cc55953ad8ae..39681a573698 100644
--- a/nixos/modules/misc/licenses.nix
+++ b/nixos/modules/misc/licenses.nix
@@ -6,6 +6,8 @@ let
 
   cfg = config.nixpkgs.licenses;
 
+  accept = x: x == "accept";
+
 in
 
 {
@@ -22,6 +24,19 @@ in
         '';
       };
 
+      oracleBinaryCodeLicenseForJava = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Say "accept" if you accept the:
+
+          Oracle Binary Code License Agreement for the Java SE Platform Products and JavaFX
+ 
+          The full license text is at:
+          http://www.oracle.com/technetwork/java/javase/terms/license/index.html
+        '';
+      };
+
     };
 
   };
@@ -33,6 +48,9 @@ in
 
       allowUnfree = cfg.allowUnfree;
 
+      blacklistedLicenses = []
+        ++ lib.optional (!accept cfg.oracleBinaryCodeLicenseForJava) lib.licenses.oraclejavabcl;
+
     };
 
   };
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index fe7bec54ba02..904bb0dae62a 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -19,7 +19,7 @@ let
   allowUnfree = config.allowUnfree or false || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
 
   whitelist = config.whitelistedLicenses or [];
-  blacklist = config.blacklistedLicenses or [];
+  blacklist = config.blacklistedLicenses or [ lib.licenses.oraclejavabcl ];
 
   ifDarwin = attrs: if system == "x86_64-darwin" then attrs else {};
 
