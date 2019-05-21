From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microwindows: init at unstable-2019-05-20
Date: Tue, 21 May 2019 22:04:45 +0000
Message-ID: <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
In-Reply-To: <61837@nixpkgs.nixlore.dev>
References: <61837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61837/commits/890916d817c2ad45506d4f4b844a0170e252ee08
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/microwindows/default.nix | 58 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/servers/microwindows/default.nix

diff --git a/pkgs/servers/microwindows/default.nix b/pkgs/servers/microwindows/default.nix
new file mode 100644
index 000000000000..f5f32d1b982b
--- /dev/null
+++ b/pkgs/servers/microwindows/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchFromGitHub, automake, gcc, zlib, libpng, libjpeg
+ , freetype, libX11, libXext, buildPackages, yacc, flex }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  version = "unstable-2019-05-20";
+  pname = "microwindows";
+
+  src = fetchFromGitHub {
+    owner = "ghaerr";
+    repo = "microwindows";
+    rev = "ad3164ddd42fb28761a04ec69534e4486a5894f8";
+    sha256 = "0qddkzwax96i0g73ir378s37b3xhihpz2146a3yph4l2p6lcdd8i";
+  };
+
+  sourceRoot = "source/src";
+
+  patchPhase = ''
+    cp Configs/config.linux-X11 config
+    # canceled failing demo
+    substituteInPlace demos/nuklear/Makefile --replace "all:" "#all:"
+  '';
+
+  nativeBuildInputs = [ gcc ];
+  depsBuildBuild = [ automake yacc flex buildPackages.stdenv.cc ];
+  buildInputs = [ libpng libjpeg freetype libX11 libXext zlib ];
+
+  makeFlags = [
+    "HOSTCC=gcc"
+    "LEX=flex"
+    "HAVE_JPEG_SUPPORT=Y"
+    "INSTALL_PREFIX=${placeholder "out"}"
+    "INSTALL_OWNER1= INSTALL_OWNER2="
+  ];
+
+  # copy missing binaries
+  postInstall = ''
+    cp bin/* $out/bin
+  '';
+
+  postFixup =
+  ''
+      find "$out/bin" -executable -exec \
+      patchelf \
+      --replace-needed /build/source/src/lib/libnano-X.so "$out/lib/libnano-X.so" \
+      --replace-needed /build/source/src/lib/libmwin.so "$out/lib/libmwin.so" \
+      {} \;
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A small graphical windowing system";
+    homepage = "http://microwindows.org";
+    license = licenses.mpl11;
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11041b4b3868..821e2f98332c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15174,6 +15174,7 @@ in
   meteor = callPackage ../servers/meteor { };
 
   micronaut = callPackage ../development/tools/micronaut {};
+  microwindows = callPackage ../servers/microwindows { };
 
   minio = callPackage ../servers/minio { };
 
