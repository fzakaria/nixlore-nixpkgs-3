From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bower: init and add erictapen as maintainer
Date: Wed, 27 Sep 2017 15:26:14 +0000
Message-ID: <29856.patch.15db91fe5457@nixpkgs.nixlore.dev>
In-Reply-To: <29856@nixpkgs.nixlore.dev>
References: <29856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29856/commits/15db91fe5457bf8768e47ee79e96b0b8f83c7837
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../networking/mailreaders/bower/default.nix  | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/bower/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ec0d49dd35da..c4f6b3f947cb 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -190,6 +190,7 @@
   eqyiel = "Ruben Maher <r@rkm.id.au>";
   ericbmerritt = "Eric Merritt <eric@afiniate.com>";
   ericsagnes = "Eric Sagnes <eric.sagnes@gmail.com>";
+  erictapen = "Justin Humm <justin.humm@posteo.de>";
   erikryb = "Erik Rybakken <erik.rybakken@math.ntnu.no>";
   ertes = "Ertugrul Söylemez <esz@posteo.de>";
   ethercrow = "Dmitry Ivanov <ethercrow@gmail.com>";
diff --git a/pkgs/applications/networking/mailreaders/bower/default.nix b/pkgs/applications/networking/mailreaders/bower/default.nix
new file mode 100644
index 000000000000..fcc7a2873950
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/bower/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, mercury, ncurses, gpgme, pandoc, gawk }:
+
+stdenv.mkDerivation rec {
+  name = "bower-${version}";
+  version = "2017-08-05";
+
+  src = fetchFromGitHub {
+    owner = "wangp";
+    repo = "bower";
+    rev = "ff95a1eb709ba998913a78b6bf7c50ef4ed480af";
+    sha256 = "0m6zmcz132ylaisvz73skpw4f9bg3av0dljzf43db3g2cm1wwi2d";
+  };
+
+  buildInputs = [ mercury ncurses gpgme pandoc gawk ];
+
+  buildPhase = ''
+    patchShebangs make_man
+    make man
+    make PARALLEL=-j6
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/man/man1
+    mv bower.1 $out/share/man/man1/
+    mkdir -p $out/bin
+    mv bower $out/bin/
+  '';
+
+  meta = {
+    homepage = https://github.com/wangp/bower;
+    description = "A curses terminal client for the Notmuch email system ";
+    maintainers = with stdenv.lib.maintainers; [ erictapen ];
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e929ef3a9c15..197b1e8516e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13695,6 +13695,8 @@ with pkgs;
 
   brackets = callPackage ../applications/editors/brackets { gconf = gnome3.gconf; };
 
+  bower = callPackage ../applications/networking/mailreaders/bower { };
+
   bristol = callPackage ../applications/audio/bristol { };
 
   bs1770gain = callPackage ../applications/audio/bs1770gain {
