From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] otool & setFile: only allow on darwin
Date: Wed, 03 Jul 2013 22:54:54 +0000
Message-ID: <711.patch.2a21046f246b@nixpkgs.nixlore.dev>
In-Reply-To: <711@nixpkgs.nixlore.dev>
References: <711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/711/commits/2a21046f246b9c3b1351d116c5193980477bc19e
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/otool/default.nix   | 3 +++
 pkgs/development/tools/misc/setFile/default.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/tools/misc/otool/default.nix b/pkgs/development/tools/misc/otool/default.nix
index aa365fc29d59..21eb2b591c22 100644
--- a/pkgs/development/tools/misc/otool/default.nix
+++ b/pkgs/development/tools/misc/otool/default.nix
@@ -1,5 +1,8 @@
 { stdenv }:
 
+# this tool only exists on darwin
+assert stdenv.isDarwin;
+
 stdenv.mkDerivation {
   name = "otool";
 
diff --git a/pkgs/development/tools/misc/setFile/default.nix b/pkgs/development/tools/misc/setFile/default.nix
index 9f86184634f1..e3fbd2cbc6da 100644
--- a/pkgs/development/tools/misc/setFile/default.nix
+++ b/pkgs/development/tools/misc/setFile/default.nix
@@ -1,5 +1,8 @@
 { stdenv }:
 
+# this tool only exists on darwin
+assert stdenv.isDarwin;
+
 stdenv.mkDerivation {
   name = "setFile";
 
