From: "Fulvio Casali" <fulviocasali@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (Does not work yet) Build wxMac 2.8.12 on OS X Snow Leopard (10.6.8).
Date: Sat, 06 Apr 2013 17:34:48 +0000
Message-ID: <453.patch.51e89ef676e5@nixpkgs.nixlore.dev>
In-Reply-To: <453@nixpkgs.nixlore.dev>
References: <453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453/commits/51e89ef676e5605442051a3f7b72a83f2d22e8d8
X-GitHub-Login: fulv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/wxMac/default.nix | 45 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/wxMac/default.nix

diff --git a/pkgs/os-specific/darwin/wxMac/default.nix b/pkgs/os-specific/darwin/wxMac/default.nix
new file mode 100644
index 000000000000..86bc48667f4e
--- /dev/null
+++ b/pkgs/os-specific/darwin/wxMac/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchurl, darwinX11AndOpenGL }:
+
+assert stdenv.isDarwin;
+
+stdenv.mkDerivation rec {
+  name = "wxMac-${version}";
+  version = "2.8.12";
+
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/project/wxwindows/${version}/${name}.tar.gz";
+    sha256 = "11qzcbx5kpl22jirfjbjzaax488r1ar2qiw8q7yz7r45b2y1x7gx";
+  };
+
+  buildInputs = [ darwinX11AndOpenGL ];
+  preConfigure = ''
+    export arch_flags="-arch i386"
+  '';
+  configureFlags = ''
+    --enable-unicode --enable-debug --disable-shared
+    --with-expat
+    --enable-display
+    --with-opengl
+    --with-libjpeg
+    --with-libtiff
+    --with-libpng
+    --with-zlib
+    --enable-dnd
+    --enable-clipboard
+    --enable-webkit
+    --enable-svg
+    --enable-std_string
+    --with-osx_carbon
+    --with-macosx-sdk=/Developer/SDKs/MacOSX10.6.sdk
+    --with-macosx-version-min=10.6
+  '';
+
+  meta = {
+    description = "Cross-Platform GUI Library";
+    homepage = "http://www.wxwidgets.org";
+    maintainers = [ stdenv.lib.maintainers.garbas ];
+    license = "wxWindows Licence";
+    platforms = stdenv.lib.platforms.darwin;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ee3afa97568..dc888451ed83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4593,6 +4593,10 @@ let
 
   darwinX11AndOpenGL = callPackage ../os-specific/darwin/native-x11-and-opengl { };
 
+  wxMac = callPackage ../os-specific/darwin/wxMac {
+    stdenv = overrideGCC stdenv gccApple;
+  };
+
   mesa = if stdenv.isDarwin then darwinX11AndOpenGL else
     callPackage ../development/libraries/mesa { };
 
