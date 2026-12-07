From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/67] rocmPackages_10.rocgdb: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:07 +0000
Message-ID: <598757.patch.96fa047b0d02@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/96fa047b0d02fe96b9e3e894d6976ac25405613b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130507.rXYBAuYqoeufPNsKkt1u4OynYbhuhoUzmaH_GwPFdBQ@z>

---
 pkgs/development/rocm-modules/10/default.nix    |  2 +-
 .../rocm-modules/10/rocgdb/default.nix          | 17 +++++++++++++----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 21250debbd9d..862bfe96235d 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -102,7 +102,7 @@ let
 
       #rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
 
-      #rocgdb = self.callPackage ./rocgdb { };
+      rocgdb = self.callPackage ./rocgdb { };
 
       rocdbgapi = self.callPackage ./rocdbgapi { };
 
diff --git a/pkgs/development/rocm-modules/10/rocgdb/default.nix b/pkgs/development/rocm-modules/10/rocgdb/default.nix
index 121cf2567c22..074ae98e5d45 100644
--- a/pkgs/development/rocm-modules/10/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/10/rocgdb/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-oml/HLExnnjh7+axeWPZRWecpwK2BnzVOaGvXYhrxKs=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-/cZuOrBZhdKlNDAfUeo38LJlH7mz7B3kMVXjlWCJR98=";
   };
 
   nativeBuildInputs = [
@@ -106,7 +106,16 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "ROCm source-level debugger for Linux, based on GDB";
     homepage = "https://github.com/ROCm/ROCgdb";
-    license = lib.licenses.gpl3Plus;
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3Plus
+      lgpl2Plus
+      lgpl2Only
+      bsd3
+      bsd2
+      mit
+      publicDomain
+    ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
