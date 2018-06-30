From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_gnome3.tracker-miners:_2.0.4_=E2=86=92_2.0.5?=
Date: Sat, 30 Jun 2018 00:32:25 +0000
Message-ID: <42797.patch.6589358664ff@nixpkgs.nixlore.dev>
In-Reply-To: <42797@nixpkgs.nixlore.dev>
References: <42797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42797/commits/6589358664ff47d6dab0f1c3ee47ef4839185a8c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/core/tracker-miners/default.nix   | 29 ++-----------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
index 44b0de37d69c..dc55fa9a7b4a 100644
--- a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
+++ b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
@@ -7,16 +7,13 @@
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
   pname = "tracker-miners";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${gnome3.versionBranch version}/${name}.tar.xz";
-    sha256 = "0mp9m2waii583sjgr61m1ni6py6dry11r0rzidgvw1g4cxhn89j6";
+    sha256 = "00k8nb8dbkjnqjk12gcs5n2cm6yny553qildsm5b2c8nfs1w16b4";
   };
 
-  # https://github.com/NixOS/nixpkgs/issues/39547
-  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ giflib ];
-
   nativeBuildInputs = [
     intltool
     itstool
@@ -71,31 +68,11 @@ stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       inherit (gnome3) tracker;
     })
-    # https://bugzilla.gnome.org/show_bug.cgi?id=795573
-    (fetchurl {
-      url = https://bugzilla.gnome.org/attachment.cgi?id=371422;
-      sha256 = "1rzwzrc7q73k42s1j1iw52chy10w6y3xksfrzg2l42nn9wk7n281";
-    })
-    # https://bugzilla.gnome.org/show_bug.cgi?id=795574
-    (fetchurl {
-      url = https://bugzilla.gnome.org/attachment.cgi?id=371423;
-      sha256 = "0b2ck8z4b2yrgwg4v9jsac5n8h3a91qkp90vv17wxcvr4v50fg48";
-    })
-    # https://bugzilla.gnome.org/show_bug.cgi?id=795575
-    (fetchurl {
-      url = https://bugzilla.gnome.org/attachment.cgi?id=371424;
-      sha256 = "03i29fabxrpraydh7712vdrc571qmiq0l4axj24gbi6h77xn7mxc";
-    })
     # https://bugzilla.gnome.org/show_bug.cgi?id=795576
     (fetchurl {
       url = https://bugzilla.gnome.org/attachment.cgi?id=371427;
       sha256 = "187flswvzymjfxwfrrhizb1cvs780zm39aa3i2vwa5fbllr7kcpf";
     })
-    # https://bugzilla.gnome.org/show_bug.cgi?id=795577
-    (fetchurl {
-      url = https://bugzilla.gnome.org/attachment.cgi?id=371425;
-      sha256 = "05m629469jr2lm2cjs54n7xwyim2d5rwwvdjxzcwh5qpfjds5phm";
-    })
   ];
 
   passthru = {
@@ -114,7 +91,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
   '';
-  
+
   # https://bugzilla.gnome.org/show_bug.cgi?id=796145
   postFixup = ''
     rm $out/share/tracker/miners/org.freedesktop.Tracker1.Miner.RSS.service
