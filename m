From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/9]_nixos/movim:_concatStringsSep_+_map_=E2=86=92_conca?= =?utf-8?q?tMapStringsSep?=
Date: Sat, 21 Nov 2026 05:45:43 +0000
Message-ID: <591174.patch.574f6b6a0f33@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/574f6b6a0f339fca58419b1d57c8704ea210b286
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054543.ZNExHahsmlnN4ZPIiOPznJJ0qmZokf-LiovW-421NZE@z>

---
 nixos/modules/services/web-apps/movim.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 683301c72795..3e7af0bdf800 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -515,18 +515,16 @@ in
           let
             appDir = "$out/share/php/movim";
 
-            findTextFileNames = lib.concatStringsSep " -o " (
-              map (n: ''-iname "*.${n}"'') [
-                "css"
-                "ini"
-                "js"
-                "json"
-                "manifest"
-                "mjs"
-                "svg"
-                "webmanifest"
-              ]
-            );
+            findTextFileNames = lib.concatMapStringsSep " -o " (n: ''-iname "*.${n}"'') [
+              "css"
+              "ini"
+              "js"
+              "json"
+              "manifest"
+              "mjs"
+              "svg"
+              "webmanifest"
+            ];
           in
           (cfg.package.override (
             {
