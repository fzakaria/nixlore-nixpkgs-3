From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evopedia: version bump to 0.4.4
Date: Sun, 05 Apr 2015 15:10:08 +0000
Message-ID: <7182.patch.5cc364d562d8@nixpkgs.nixlore.dev>
In-Reply-To: <7182@nixpkgs.nixlore.dev>
References: <7182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7182/commits/5cc364d562d883421037c1a4300cddc4304c3c45
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/evopedia/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/evopedia/default.nix b/pkgs/applications/misc/evopedia/default.nix
index 5ad82c9239c8..b7403d4826b2 100644
--- a/pkgs/applications/misc/evopedia/default.nix
+++ b/pkgs/applications/misc/evopedia/default.nix
@@ -1,12 +1,13 @@
 {stdenv, fetchgit, bzip2, qt4, libX11}:
 
 stdenv.mkDerivation rec {
-  name = "evopedia-0.4.2";
+  name = "evopedia-${version}";
+  version = "0.4.4";
 
   src = fetchgit {
-    url = git://gitorious.org/evopedia/evopedia.git;
-    rev = "v0.4.2" ;
-    md5 = "a2f19ed6e4d936c28cee28d44387b682";
+    url = https://github.com/evopedia/evopedia_qt;
+    rev = "refs/tags/v${version}";
+    sha256 = "1biq9zaj8nhxx1pixidsn97iwp9qy1yslgl0znpa4d4p35jcg48g";
   };
 
   configurePhase = ''
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "Offline Wikipedia Viewer";
     homepage = http://www.evopedia.info;
     license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [viric];
+    maintainers = with stdenv.lib.maintainers; [ qknight ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
