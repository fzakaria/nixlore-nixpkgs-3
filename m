From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] openssh_gssapi: add updateScript
Date: Mon, 28 Dec 2026 23:21:40 +0000
Message-ID: <608718.patch.2749c2a0b4fa@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/2749c2a0b4fa78fc71221eaa615acdd13685f8aa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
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
