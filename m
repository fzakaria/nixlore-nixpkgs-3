From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nheko: 0.6.4 -> 0.7.1
Date: Fri, 24 Apr 2020 08:15:59 +0000
Message-ID: <85922.patch.6d4c381838dc@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922/commits/6d4c381838dceb888872861f863672175ef909ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 2175ec5330f1..67b8cd6fa419 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -11,8 +11,10 @@
 , qtmacextras
 , qtmultimedia
 , qttools
+, qtquickcontrols2
+, qtgraphicaleffects
 , mtxclient
-, boost
+, boost17x
 , spdlog
 , olm
 , pkgconfig
@@ -21,13 +23,13 @@
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.6.4";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
     rev = "v${version}";
-    sha256 = "19dkc98l1q4070v6mli4ybqn0ip0za607w39hjf0x8rqdxq45iwm";
+    sha256 = "12sxibbrn79sxkf9jrm7jrlj7l5vz15claxrrll7pkv9mv44wady";
   };
 
   # If, on Darwin, you encounter the error
@@ -57,13 +59,15 @@ mkDerivation rec {
     tweeny
     mtxclient
     olm
-    boost
+    boost17x
     lmdb
     spdlog
     cmark
     qtbase
     qtmultimedia
     qttools
+    qtquickcontrols2
+    qtgraphicaleffects
   ] ++ lib.optional stdenv.isDarwin qtmacextras;
 
   enableParallelBuilding = true;
