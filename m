From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bower: fix up
Date: Wed, 27 Sep 2017 15:26:15 +0000
Message-ID: <29856.patch.61bb2d44ef7c@nixpkgs.nixlore.dev>
In-Reply-To: <29856@nixpkgs.nixlore.dev>
References: <29856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29856/commits/61bb2d44ef7c0bad1dc039fad7fced516128f7bc
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/bower/default.nix  | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/bower/default.nix b/pkgs/applications/networking/mailreaders/bower/default.nix
index fcc7a2873950..dc412e5645d4 100644
--- a/pkgs/applications/networking/mailreaders/bower/default.nix
+++ b/pkgs/applications/networking/mailreaders/bower/default.nix
@@ -1,36 +1,36 @@
-{ stdenv, fetchFromGitHub, mercury, ncurses, gpgme, pandoc, gawk }:
+{ stdenv, fetchFromGitHub, gawk, mercury, pandoc, ncurses, gpgme }:
 
 stdenv.mkDerivation rec {
   name = "bower-${version}";
-  version = "2017-08-05";
+  version = "2017-09-27";
 
   src = fetchFromGitHub {
     owner = "wangp";
     repo = "bower";
-    rev = "ff95a1eb709ba998913a78b6bf7c50ef4ed480af";
-    sha256 = "0m6zmcz132ylaisvz73skpw4f9bg3av0dljzf43db3g2cm1wwi2d";
+    rev = "e4918ed581984bf2813f51f007a0aaaa7fa0da7f";
+    sha256 = "13np5yharjik1pp23cfgffi0g0ikl6pl5sqqyy0ki7gk7gyy913i";
   };
 
-  buildInputs = [ mercury ncurses gpgme pandoc gawk ];
+  nativeBuildInputs = [ gawk mercury pandoc ];
 
-  buildPhase = ''
-    patchShebangs make_man
-    make man
-    make PARALLEL=-j6
-  '';
+  buildInputs = [ ncurses gpgme ];
+
+  makeFlags = [ "PARALLEL=-j$(NIX_BUILD_CORES)" "bower" "man" ];
 
   installPhase = ''
-    mkdir -p $out/share/man/man1
-    mv bower.1 $out/share/man/man1/
     mkdir -p $out/bin
     mv bower $out/bin/
+    mkdir -p $out/share/man/man1
+    mv bower.1 $out/share/man/man1/
   '';
 
-  meta = {
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
     homepage = https://github.com/wangp/bower;
-    description = "A curses terminal client for the Notmuch email system ";
-    maintainers = with stdenv.lib.maintainers; [ erictapen ];
-    license = stdenv.lib.licenses.gpl3;
-    platforms = stdenv.lib.platforms.linux;
+    description = "A curses terminal client for the Notmuch email system";
+    maintainers = with maintainers; [ erictapen ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
   };
 }
