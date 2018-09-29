From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tclcl: init at 1.20
Date: Sat, 29 Sep 2018 13:27:05 +0000
Message-ID: <47524.patch.4a1dcdf612da@nixpkgs.nixlore.dev>
In-Reply-To: <47524@nixpkgs.nixlore.dev>
References: <47524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47524/commits/4a1dcdf612da8cd48652dc414ad7668efdf89403
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tclcl/default.nix | 53 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/libraries/tclcl/default.nix

diff --git a/pkgs/development/libraries/tclcl/default.nix b/pkgs/development/libraries/tclcl/default.nix
new file mode 100644
index 000000000000..94d1803119eb
--- /dev/null
+++ b/pkgs/development/libraries/tclcl/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, autoreconfHook, fetchurl, tk, tcl, otcl, xlibs, zlib }:
+stdenv.mkDerivation rec {
+  version = "1.20";
+
+  name = "tclcl-${version}";
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/otcl-tclcl/files/TclCL/${version}/tclcl-src-${version}.tar.gz";
+    sha256 = "0y6w0vrszhmggq8j20phsg2h9n12hjzi0zlawllk5hfin721xzb4";
+  };
+
+  CFLAGS = "-DUSE_INTERP_ERRORLINE -DUSE_INTERP_RESULT";
+
+  postPatch = ''
+    # Makefile seems to be ignoring CFLAGS
+    substituteInPlace Makefile.in \
+      --replace 'CFLAGS'' + "\t" + ''= ' 'CFLAGS = @CFLAGS@ ' 
+
+    substituteInPlace conf/configure.in.z \
+      --replace 'ZLIB_H_PLACES_D="$d' 'ZLIB_H_PLACES_D="${zlib.dev}/include'
+
+    substituteInPlace conf/configure.in.tk \
+      --replace 'TK_H_PLACES_D="$d' 'TK_H_PLACES_D="${tk.dev}/include'
+  '';
+
+  nativeBuildInputs = [ 
+    autoreconfHook 
+    xlibs.libX11 xlibs.libXt xlibs.libXext 
+    ];
+
+  configureFlags = [
+    "--with-tcl=${tcl}"
+    "--with-tcl-ver=${tcl.release}"
+    "--with-tk=${tk}"
+    "--with-tk-ver=${tk.release}"
+    "--with-otcl=${otcl}"
+    "--with-zlib=${zlib}"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/include
+    mkdir -p $out/lib
+    mkdir -p $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Tcl/C++ interface";
+    homepage = http://otcl-tclcl.sourceforge.net/tclcl/;
+    license = licenses.free;
+    maintainers = [ maintainers.pschuprikov ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 606a14c269ea..90ab07b8936b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12282,6 +12282,8 @@ with pkgs;
 
   tclap = callPackage ../development/libraries/tclap {};
 
+  tclcl = callPackage ../development/libraries/tclcl {};
+
   tcllib = callPackage ../development/libraries/tcllib { };
 
   tcltls = callPackage ../development/libraries/tcltls { };
