From: "Xavier Vello" <xavier.vello@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeFrameworks.ktexteditor: compile with editorconfig-core-c
Date: Tue, 06 Aug 2019 20:44:44 +0000
Message-ID: <66231.patch.2780e0b6cb3a@nixpkgs.nixlore.dev>
In-Reply-To: <66231@nixpkgs.nixlore.dev>
References: <66231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66231/commits/2780e0b6cb3a7109e6959497548a220e9850a41c
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add one small dependency to ktexteditor to make it
support the .editorconfig configuration format.
---
 pkgs/development/libraries/kde-frameworks/ktexteditor.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/ktexteditor.nix b/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
index c633aee30a1b..98f9b3f82ca2 100644
--- a/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
+++ b/pkgs/development/libraries/kde-frameworks/ktexteditor.nix
@@ -2,7 +2,8 @@
   mkDerivation, lib,
   extra-cmake-modules, perl,
   karchive, kconfig, kguiaddons, ki18n, kiconthemes, kio, kparts, libgit2,
-  qtscript, qtxmlpatterns, sonnet, syntax-highlighting, qtquickcontrols
+  qtscript, qtxmlpatterns, sonnet, syntax-highlighting, qtquickcontrols,
+  editorconfig-core-c
 }:
 
 mkDerivation {
@@ -12,6 +13,7 @@ mkDerivation {
   buildInputs = [
     karchive kconfig kguiaddons ki18n kiconthemes kio libgit2 qtscript
     qtxmlpatterns sonnet syntax-highlighting qtquickcontrols
+    editorconfig-core-c
   ];
   propagatedBuildInputs = [ kparts ];
 }
