From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] added non + myself to maintainers
Date: Sat, 10 Oct 2015 16:02:04 +0000
Message-ID: <10305.patch.9386c81b5d55@nixpkgs.nixlore.dev>
In-Reply-To: <10305@nixpkgs.nixlore.dev>
References: <10305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10305/commits/9386c81b5d555bd8c63a5a5db8c1fbef937fe327
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     |  1 +
 pkgs/applications/audio/non/default.nix | 26 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  5 +++--
 3 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/audio/non/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 707e1cbab8be..8a0e4042ecd1 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -194,6 +194,7 @@
   muflax = "Stefan Dorn <mail@muflax.com>";
   nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   nckx = "Tobias Geerinckx-Rice <tobias.geerinckx.rice@gmail.com>";
+  nico202 = "Nicolò Balzarotti <anothersms@gmail.com>";
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
   np = "Nicolas Pouillard <np.nix@nicolaspouillard.fr>";
   nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
new file mode 100644
index 000000000000..e283d12571f9
--- /dev/null
+++ b/pkgs/applications/audio/non/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchgit, pkgconfig, python2, cairo, libjpeg, ntk, libjack2, libsndfile, ladspaH, liblrdf, liblo, libsigcxx}:
+
+stdenv.mkDerivation rec {
+  name = "non";
+  version = "2015-10-6";
+  src = fetchgit {
+    url = "git://github.com/original-male/non.git";
+    rev = "88fe7e7b97c97b8733506685f043cbc71b196646";
+    sha256 = "1v5lks2m27837p84x9ffrl6rgdgx1my29n2cq27ifd13w9y8694s";
+  };
+
+    buildInputs = [ pkgconfig python2 cairo libjpeg ntk libjack2 libsndfile ladspaH liblrdf liblo libsigcxx ];
+    configurePhase = ''python waf configure --prefix=$out'';
+    buildPhase = ''python waf build'';
+    installPhase = ''python waf install'';
+
+  meta = {
+    description = "Lightweight and lightning fast modular Digital Audio
+Workstation";
+    version = "${version}";
+    homepage = "http://non.tuxfamily.org/";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = stdenv.lib.maintainers.nico202;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea926a80dac4..505e8e113c1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7694,6 +7694,8 @@ let
     nix = pkgs.nixUnstable;
   };
 
+  non = callPackage ../applications/audio/non { };
+  
   nspr = callPackage ../development/libraries/nspr { };
 
   nss = lowPrio (callPackage ../development/libraries/nss { });
@@ -12377,7 +12379,7 @@ let
 
   pencil = callPackage ../applications/graphics/pencil { };
 
-  perseus = callPackage ../applications/science/math/perseus {};  
+  perseus = callPackage ../applications/science/math/perseus {};
 
   petrifoo = callPackage ../applications/audio/petrifoo {
     inherit (gnome) libgnomecanvas;
@@ -15186,4 +15188,3 @@ tweakAlias = _n: alias: with lib;
   else alias;
 
 in lib.mapAttrs tweakAlias aliases // self; in pkgs
-
