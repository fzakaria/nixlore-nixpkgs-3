From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] konsole: wrap with Qt path
Date: Fri, 30 Oct 2015 21:47:58 +0000
Message-ID: <10731.patch.19ebf93df322@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/19ebf93df322a9be23eaedcee55895358fc71ba4
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/konsole.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/kde-apps-15.08/konsole.nix b/pkgs/applications/kde-apps-15.08/konsole.nix
index ce98c17443fc..4b4cba2a3779 100644
--- a/pkgs/applications/kde-apps-15.08/konsole.nix
+++ b/pkgs/applications/kde-apps-15.08/konsole.nix
@@ -2,6 +2,7 @@
 , lib
 , extra-cmake-modules
 , kdoctools
+, makeQtWrapper
 , qtscript
 , kbookmarks
 , kcompletion
@@ -30,6 +31,7 @@ kdeApp {
   nativeBuildInputs = [
     extra-cmake-modules
     kdoctools
+    makeQtWrapper
   ];
   buildInputs = [
     qtscript
@@ -56,6 +58,9 @@ kdeApp {
     ki18n
     kwindowsystem
   ];
+  postInstall = ''
+    wrapQtProgram "$out/bin/konsole"
+  '';
   meta = {
     license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
     maintainers = [ lib.maintainers.ttuegel ];
