From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-platform: init at 2017-09-25
Date: Tue, 26 Sep 2017 08:08:19 +0000
Message-ID: <29793.patch.b402ae78bf5b@nixpkgs.nixlore.dev>
In-Reply-To: <29793@nixpkgs.nixlore.dev>
References: <29793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29793/commits/b402ae78bf5b42ccc8d761eb758b9709a06922a3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/gtkplatform/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/misc/gtkplatform/default.nix

diff --git a/pkgs/misc/gtkplatform/default.nix b/pkgs/misc/gtkplatform/default.nix
new file mode 100644
index 000000000000..69b0ac9137cd
--- /dev/null
+++ b/pkgs/misc/gtkplatform/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub, qmake, pkgconfig, gtk3, libnotify }:
+
+stdenv.mkDerivation rec {
+  name = "gtkplatform-2017-09-25";
+  src = fetchFromGitHub {
+    owner = "CrimsonAS";
+    repo = "gtkplatform";
+    rev = "7f72dbca58794d9bd15efc7f2c3ae43aea0dc263";
+    sha256 = "1pbzhaqkbapca50x6n8fkdg8aqzss02bn63pr9sizl5a2d4b9y2m";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ gtk3 libnotify ];
+  nativeBuildInputs = [ qmake pkgconfig ];
+
+  installPhase = ''
+    make INSTALL_ROOT=$NIX_QT5_TMP install
+    mv $NIX_QT5_TMP/$NIX_QT5_TMP $out
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19a4432dfb82..34008addb826 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2417,6 +2417,8 @@ with pkgs;
 
   gtkgnutella = callPackage ../tools/networking/p2p/gtk-gnutella { };
 
+  gtkplatform = libsForQt5.callPackage ../misc/gtkplatform { };
+
   gtkvnc = callPackage ../tools/admin/gtk-vnc {};
 
   gtmess = callPackage ../applications/networking/instant-messengers/gtmess { };
