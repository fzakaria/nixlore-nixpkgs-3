From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: check maintainer and team types
Date: Thu, 31 Dec 2026 23:34:47 +0000
Message-ID: <609980.patch.f7184ed86512@nixpkgs.nixlore.dev>
In-Reply-To: <609980@nixpkgs.nixlore.dev>
References: <609980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609980/commits/f7184ed86512538b683e4338d6e355186978707d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta-types.nix                 | 34 ++++++++++++++++++++++++++++++
 pkgs/stdenv/generic/check-meta.nix |  8 ++++---
 2 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/lib/meta-types.nix b/lib/meta-types.nix
index a907d1676061..8347dae2ffcf 100644
--- a/lib/meta-types.nix
+++ b/lib/meta-types.nix
@@ -65,6 +65,11 @@ lib.fix (self: {
     verify = isInt;
   };
 
+  unsigned = {
+    name = "unsigned int";
+    verify = v: isInt v && v >= 0;
+  };
+
   float = {
     name = "float";
     verify = isFloat;
@@ -85,6 +90,11 @@ lib.fix (self: {
     verify = isList;
   };
 
+  null = {
+    name = "null";
+    verify = v: v == null;
+  };
+
   attrsOf =
     t:
     assert isTypeDef t;
@@ -234,4 +244,28 @@ lib.fix (self: {
           ) (attrNames v);
     };
 
+  # TODO: unify this with lib/tests/maintainer-module.nix.
+  # See https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
+  maintainer = self.record {
+    name = self.str;
+    github = self.str;
+    githubId = self.unsigned;
+    email = self.str;
+    matrix = self.str;
+    keys = self.listOf (
+      self.record {
+        fingerprint = self.str;
+      }
+    );
+  };
+
+  team = self.record {
+    members = self.listOf self.maintainer;
+    scope = self.str;
+    shortName = self.str;
+    enableFeatureFreezePing = self.bool;
+    github = self.str;
+    githubId = self.unsigned;
+    githubMaintainers = self.listOf self.maintainer;
+  };
 })
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..6d8f8391a956 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -257,6 +257,8 @@ let
         both
         not
         derivation
+        maintainer
+        team
         ;
       platforms = listOf (either str attrs); # see lib.meta.platformMatch
     in
@@ -278,9 +280,9 @@ let
         in
         either licenseType (listOf licenseType);
       sourceProvenance = listOf attrs;
-      maintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
-      nonTeamMaintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
-      teams = listOf attrs; # TODO similar to maintainers, use a teams type
+      maintainers = listOf maintainer;
+      nonTeamMaintainers = listOf maintainer;
+      teams = listOf team;
       priority = int;
       pkgConfigModules = listOf str;
       cmakeConfigModules = listOf str;
