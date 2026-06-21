From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimal-bootstrap/utils: use checkedDerivation
Date: Sun, 21 Jun 2026 00:00:59 +0000
Message-ID: <533770.patch.be75b47728a4@nixpkgs.nixlore.dev>
In-Reply-To: <533770@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770/commits/be75b47728a47f27aa0ce2125b8fe65842bb4288
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/utils.nix         | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index d2b28ab1b4af..1c78a4a89e0a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -31,31 +31,30 @@ rec {
       passthru = attrs.passthru or { };
       validity = assertValidity { inherit meta attrs; };
       meta = commonMeta { inherit validity attrs; };
-      baseDrv = derivation (
-        {
-          inherit (buildPlatform) system;
-          # redefining from meta to avoid forcing the thunk until it's used
-          name = attrs.name or "${attrs.pname}-${attrs.version}";
-        }
-        // maybeContentAddressed
-        // (removeAttrs attrs removedAttributeNames)
-      );
+      baseDrvAttrs = {
+        inherit (buildPlatform) system;
+        # redefining from meta to avoid forcing the thunk until it's used
+        name = attrs.name or "${attrs.pname}-${attrs.version}";
+      }
+      // maybeContentAddressed
+      // (removeAttrs attrs removedAttributeNames);
       passthru' =
         if passthru ? tests then
           passthru
           // {
-            tests = lib.mapAttrs (_: f: f baseDrv) passthru.tests;
+            tests = lib.mapAttrs (_: f: f final) passthru.tests;
           }
         else
           passthru;
+      final = lib.checkedDerivation validity.handled (
+        {
+          inherit meta;
+          passthru = passthru';
+        }
+        // passthru'
+      ) baseDrvAttrs;
     in
-    lib.extendDerivation validity.handled (
-      {
-        inherit meta;
-        passthru = passthru';
-      }
-      // passthru'
-    ) baseDrv;
+    final;
 
   writeTextFile =
     let
