From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] Add j4-dmenu-desktop
Date: Fri, 11 Sep 2015 00:36:11 +0000
Message-ID: <9784.patch.82098aff4e9c@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/82098aff4e9c9850f6db419a5858d0e29fb34ffc
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../launchers/j4-dmenu-desktop/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/misc/launchers/j4-dmenu-desktop/default.nix

diff --git a/pkgs/misc/launchers/j4-dmenu-desktop/default.nix b/pkgs/misc/launchers/j4-dmenu-desktop/default.nix
new file mode 100644
index 000000000000..0932b2f0dc2a
--- /dev/null
+++ b/pkgs/misc/launchers/j4-dmenu-desktop/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, gcc, cmake, git }:
+stdenv.mkDerivation rec {
+  name = "j4-dmenu-desktop-${version}";
+  version = "2.13";
+
+  src = fetchurl {
+    url = https://github.com/enkore/j4-dmenu-desktop/archive/r2.13.tar.gz;
+    sha256 = "10gzi60gcjr2w19dh391mcyvfskajwsk83dxzarp2hhww1jbrixh";
+  };
+
+  cmakeFlags = [ "-DNO_TESTS=True" ];
+
+  installPhase = ''
+    make install
+    mkdir -p $out/share/man/man1
+    mv ../j4-dmenu-desktop.1 $out/share/man/man1/
+  '';
+
+  meta = {
+    description = "A fast desktop menu";
+    longDescription = ''
+      j4-dmenu-desktop is a replacement for i3-dmenu-desktop. It's purpose is to find .desktop files
+      and offer you a menu to start an application using dmenu. Since r2.7 j4-dmenu-desktop doesn't
+      require i3wm anymore and should work just fine on about any desktop environment.
+    '';
+    homepage = https://github.com/enkore/j4-dmenu-desktop;
+    maintainers = [ stdenv.lib.maintainers.aaronschif ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da574c93fed4..a33de25d2fa8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1961,6 +1961,8 @@ let
 
   isync = callPackage ../tools/networking/isync { };
 
+  j4-dmenu-desktop = callPackage ../misc/launchers/j4-dmenu-desktop { };
+
   jaaa = callPackage ../applications/audio/jaaa { };
 
   jd-gui = callPackage_i686 ../tools/security/jd-gui { };
