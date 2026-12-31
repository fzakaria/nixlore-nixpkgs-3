From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt-box-editor: unstable-2019-07-14 -> 1.13
Date: Thu, 31 Dec 2026 00:47:44 +0000
Message-ID: <609650.patch.16131ba996f2@nixpkgs.nixlore.dev>
In-Reply-To: <609650@nixpkgs.nixlore.dev>
References: <609650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609650/commits/16131ba996f273e1ba6582e823e210009d25eec5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qt-box-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qt/qt-box-editor/package.nix b/pkgs/by-name/qt/qt-box-editor/package.nix
index 47084069bb2f..0ebbca0a874d 100644
--- a/pkgs/by-name/qt/qt-box-editor/package.nix
+++ b/pkgs/by-name/qt/qt-box-editor/package.nix
@@ -7,14 +7,14 @@
   tesseract4,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qt-box-editor";
-  version = "unstable-2019-07-14";
+  version = "1.13";
 
   src = fetchFromGitHub {
     owner = "zdenop";
     repo = "qt-box-editor";
-    rev = "cba2929dabc6c715acd1a282ba161fee914c87f6";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3dWnAu0CLO3atjbC1zJEnL3vzsIEecDDDhW3INMfCv4=";
   };
 
@@ -46,4 +46,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.costrouc ];
     platforms = lib.platforms.all;
   };
-}
+})
