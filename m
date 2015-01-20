From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update heimdall to 1.4.1
Date: Tue, 20 Jan 2015 05:39:44 +0000
Message-ID: <5860.patch.50ee0f020b99@nixpkgs.nixlore.dev>
In-Reply-To: <5860@nixpkgs.nixlore.dev>
References: <5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5860/commits/50ee0f020b99e4409c751ac20d23c2c463023aa2
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/heimdall/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
index 227fba3d377e..17689a4848ae 100644
--- a/pkgs/tools/misc/heimdall/default.nix
+++ b/pkgs/tools/misc/heimdall/default.nix
@@ -1,14 +1,16 @@
-{ stdenv, fetchgit, pkgconfig, libusb1, udev
+{ stdenv, fetchFromGitHub, pkgconfig, libusb1, udev
 , enableGUI ? true, qt4 ? null
 }:
 
-stdenv.mkDerivation {
-  name = "heimdall-1.4.0";
+stdenv.mkDerivation rec {
+  version = "1.4.1";
+  name = "heimdall-${version}";
 
-  src = fetchgit {
-    url = git://github.com/Benjamin-Dobell/Heimdall.git;
-    rev = "refs/tags/v1.4.0";
-    sha256 = "285785d83fd4edbe98c0fa38c27772f72950a5887b255c00937a1f11c79ebf57";
+  src = fetchFromGitHub {
+    owner  = "Benjamin-Dobell";
+    repo   = "Heimdall";
+    rev    = "v${version}";
+    sha256 = "1b7xpamwvw5r2d9yf73f0axv35vg8zaz1345xs3lmsr105phnnp4";
   };
 
   buildInputs =
