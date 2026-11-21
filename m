From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/15]_nixos/movim:_concatStringsSep_+_map_=E2=86=92_con?= =?utf-8?q?catMapStringsSep?=
Date: Sat, 21 Nov 2026 05:45:43 +0000
Message-ID: <591174.patch.a4226c230288@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/a4226c230288531265b11ad952479d84d01d365c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054543.A2IQ1rpJB3eYvpSUUUxdC9wreq78g866YDh1QYAwbaM@z>

---
 nixos/modules/services/web-apps/movim.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 3283a95e4448..1116ad84d374 100644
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
