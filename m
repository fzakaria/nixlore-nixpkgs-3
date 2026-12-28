From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry: use finalAttrs
Date: Mon, 28 Dec 2026 19:33:32 +0000
Message-ID: <608626.patch.508d250ec44c@nixpkgs.nixlore.dev>
In-Reply-To: <608626@nixpkgs.nixlore.dev>
References: <608626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608626/commits/508d250ec44c792c0c372f222731d6cca935a849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/unwrapped.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 62b8c2c14d86..81af29268e78 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -33,7 +33,7 @@
   responses,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "poetry";
   version = "2.5.4";
   pyproject = true;
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8Yx33lnp1nPNW66LEM4pSuh2H+QR0sFx/cXL3JJ9Ep8=";
   };
 
@@ -153,7 +153,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/python-poetry/poetry/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/python-poetry/poetry/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://python-poetry.org/";
     description = "Python dependency management and packaging made easy";
     license = lib.licenses.mit;
@@ -163,4 +163,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "poetry";
   };
-}
+})
