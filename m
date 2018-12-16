From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tesseract: add tesseract3 top-level attr
Date: Sun, 16 Dec 2018 14:26:53 +0000
Message-ID: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379/commits/0289f4adf032d402d95a438ed18a966eeffda5cd
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                  | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
index 1b6a5556c78c..840c87de216b 100644
--- a/pkgs/applications/graphics/tesseract/default.nix
+++ b/pkgs/applications/graphics/tesseract/default.nix
@@ -6,7 +6,7 @@ let
   languages = callPackage ./languages.nix {};
 in
 {
-  tesseract = callPackage ./wrapper.nix {
+  tesseract3 = callPackage ./wrapper.nix {
     tesseractBase = base3;
     languages = languages.v3;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c886f62aa189..4a4bab568357 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19486,8 +19486,9 @@ in
   termtosvg = callPackage ../tools/misc/termtosvg { };
 
   inherit (callPackage ../applications/graphics/tesseract {})
-    tesseract
+    tesseract3
     tesseract4;
+  tesseract = tesseract3;
 
   tetraproc = callPackage ../applications/audio/tetraproc { };
 
