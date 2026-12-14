From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ocamlPackages.ocsigen-start:_8.0.0+git-2026-11-01_?= =?utf-8?q?=E2=86=92_9.0.0?=
Date: Mon, 14 Dec 2026 06:27:52 +0000
Message-ID: <602211.patch.4a5fbe95a5cb@nixpkgs.nixlore.dev>
In-Reply-To: <602211@nixpkgs.nixlore.dev>
References: <602211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602211/commits/4a5fbe95a5cb6d7eb52f4aca549f80a561c97153
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ee019735b8e80df01699577d49f4720dae5086e)
---
 .../ocaml-modules/ocsigen-start/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-start/default.nix b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
index 6ae8997d0774..d64308dbe686 100644
--- a/pkgs/development/ocaml-modules/ocsigen-start/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
@@ -14,9 +14,9 @@
   js_of_ocaml-ppx_deriving_json,
 }:
 
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "ocsigen-start";
-  version = "8.0.0+git-2026-11-01";
+  version = "9.0.0";
 
   minimalOCamlVersion = "5.3";
 
@@ -40,8 +40,8 @@ buildDunePackage {
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigen-start";
-    rev = "6a01579e13a2fb0dc0f8feb063b8aaeff4009450";
-    hash = "sha256-g1ruN8eNx1+PX0oA0uTB1wm5RMLsO8p4owJ2b9BJlDc=";
+    tag = finalAttrs.version;
+    hash = "sha256-Mcv0nj1GTV3vrOUA1KpJuQdriHE23+1fcbTPre3MX4o=";
   };
 
   postInstall = ''
@@ -58,4 +58,4 @@ buildDunePackage {
     maintainers = [ lib.maintainers.gal_bolle ];
   };
 
-}
+})
