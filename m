From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] gwenview: wrap with Qt paths
Date: Fri, 30 Oct 2015 21:47:56 +0000
Message-ID: <10731.patch.8660b7f737ba@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/8660b7f737bac693840c82357dd06fe029b1e841
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/gwenview.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/kde-apps-15.08/gwenview.nix b/pkgs/applications/kde-apps-15.08/gwenview.nix
index 4e867f4dbb10..732ac11e96d0 100644
--- a/pkgs/applications/kde-apps-15.08/gwenview.nix
+++ b/pkgs/applications/kde-apps-15.08/gwenview.nix
@@ -2,6 +2,7 @@
 , lib
 , extra-cmake-modules
 , kdoctools
+, makeQtWrapper
 , baloo
 , exiv2
 , kactivities
@@ -18,6 +19,7 @@ kdeApp {
   nativeBuildInputs = [
     extra-cmake-modules
     kdoctools
+    makeQtWrapper
   ];
   buildInputs = [
     exiv2
@@ -32,6 +34,9 @@ kdeApp {
     kio
     qtx11extras
   ];
+  postInstall = ''
+    wrapQtProgram "$out/bin/gwenview"
+  '';
   meta = {
     license = with lib.licenses; [ gpl2 fdl12 ];
     maintainers = [ lib.maintainers.ttuegel ];
