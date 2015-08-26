From: "Tobias Blaschke" <code@tobiasblaschke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] KMyMoney: Update version to 4.7.0 - TODO: change mirrors!
Date: Wed, 26 Aug 2015 12:12:42 +0000
Message-ID: <9455.patch.f4f7b27cb20b@nixpkgs.nixlore.dev>
In-Reply-To: <9455@nixpkgs.nixlore.dev>
References: <9455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9455/commits/f4f7b27cb20bb234324024ba6f05875c12c69539
X-GitHub-Login: milnet2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kmymoney/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 8a3ba47c4042..81354abea0b5 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -3,11 +3,14 @@
 , doxygen, oxygen_icons, kactivities }:
 
 stdenv.mkDerivation rec {
-  name = "kmymoney-4.6.4";
+  name = "kmymoney-4.7.0";
+  #name = "kmymoney-4.6.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/kmymoney2/${name}.tar.xz";
-    sha256 = "04n0lgi2yrx67bgjzbdbcm10pxs7l53srmp240znzw59njnjyll9";
+#    url = "mirror://sourceforge/kmymoney2/${name}.tar.xz";
+    url = http://ftp5.gwdg.de/pub/linux/kde/stable/kmymoney/4.7.0/src/kmymoney-4.7.0.tar.xz;
+    sha256 = "e4b3ce10e2fe7d84314b7e1c77a995f41488d161b716f7d67ca8de715e833e09"; # v. 4.7.0
+#    sha256 = "04n0lgi2yrx67bgjzbdbcm10pxs7l53srmp240znzw59njnjyll9"; # v 4.6.4
   };
 
   buildInputs = [ kdepimlibs perl boost gpgme gmpxx libalkimia libofx libical
