From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recordmydesktop: init at 0.3.8-svn602
Date: Wed, 16 Dec 2015 15:08:27 +0000
Message-ID: <11763.patch.1bb68f0a5b8c@nixpkgs.nixlore.dev>
In-Reply-To: <11763@nixpkgs.nixlore.dev>
References: <11763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11763/commits/1bb68f0a5b8c83c1b3df3f92916736fd879e15ed
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/recordmydesktop/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/video/recordmydesktop/default.nix

diff --git a/pkgs/applications/video/recordmydesktop/default.nix b/pkgs/applications/video/recordmydesktop/default.nix
new file mode 100644
index 000000000000..95c06d54d6e6
--- /dev/null
+++ b/pkgs/applications/video/recordmydesktop/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchsvn, automake, autoconf, zlib, popt, xorg, libvorbis, libtheora }:
+
+stdenv.mkDerivation rec {
+  name = "recordmydesktop-${version}";
+  version = "0.3.8.1-svn602";
+
+  src = fetchsvn {
+    url = https://recordmydesktop.svn.sourceforge.net/svnroot/recordmydesktop/trunk/recordmydesktop;
+    rev = 602;
+    sha256 = "1avirkc4ymrd575m616pi6wpgq1i0r5sb3qahps1g18sjpxks0lf";
+  };
+
+  buildInputs = [ automake autoconf zlib popt xorg.libICE xorg.libSM xorg.libX11 xorg.libXext xorg.libXfixes xorg.libXdamage libvorbis libtheora ];
+
+  preConfigure = ''./autogen.sh'';
+
+  meta = with stdenv.lib; {
+    description = "Desktop session recorder";
+    homepage = http://recordmydesktop.sourceforge.net/;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.DamienCassou ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 986004c56422..e05d6ff516eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2860,6 +2860,8 @@ let
 
   reaverwps = callPackage ../tools/networking/reaver-wps {};
 
+  recordmydesktop = callPackage ../applications/video/recordmydesktop { };
+
   recutils = callPackage ../tools/misc/recutils { };
 
   recoll = callPackage ../applications/search/recoll { };
