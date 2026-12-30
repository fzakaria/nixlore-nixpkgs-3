From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] openssh_gssapi: add updateScript
Date: Wed, 30 Dec 2026 06:41:57 +0000
Message-ID: <609315.patch.aae86ef0fe17@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/aae86ef0fe17a706d6395397108e0a0feff4aea3
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 2749c2a0b4fa78fc71221eaa615acdd13685f8aa)
---
 pkgs/by-name/op/openssh/gssapi.nix | 39 ++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openssh/gssapi.nix b/pkgs/by-name/op/openssh/gssapi.nix
index 63292adccb69..6e6ae2584bfb 100644
--- a/pkgs/by-name/op/openssh/gssapi.nix
+++ b/pkgs/by-name/op/openssh/gssapi.nix
@@ -1,14 +1,37 @@
+let
+  version = "10.7p2";
+
+  gssapiPatch = {
+    name = "gssapi.patch";
+    url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%25${version}-1/debian/patches/gssapi.patch";
+    hash = "sha256-WdXBUczGGSmM2fmr72+2wUtOEB2/1PpSbORoCzMxzvY=";
+  };
+in
 import ./generic.nix {
   pname = "openssh-with-gssapi";
-  version = "10.7p2";
+  inherit version;
   hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
   extraDesc = " with GSSAPI support";
 
-  extraPatches = fetchpatch: [
-    (fetchpatch {
-      name = "gssapi.patch";
-      url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.7p2-1/debian/patches/gssapi.patch";
-      hash = "sha256-WdXBUczGGSmM2fmr72+2wUtOEB2/1PpSbORoCzMxzvY=";
-    })
-  ];
+  extraPatches = fetchpatch: [ (fetchpatch gssapiPatch) ];
+
+  extraPassthru = pkgs: {
+    gssapiPatch = pkgs.fetchpatch gssapiPatch;
+    updateScript = pkgs._experimental-update-script-combinators.sequence [
+      (pkgs.gitUpdater {
+        url = "https://salsa.debian.org/ssh-team/openssh-gssapi.git";
+        rev-prefix = "debian/1%";
+        rev-suffix = "-1";
+      })
+      {
+        command = [
+          (pkgs.lib.getExe' pkgs.common-updater-scripts "update-source-version")
+          "openssh_gssapi"
+          "--ignore-same-version"
+          "--source-key=gssapiPatch"
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
+  };
 }
