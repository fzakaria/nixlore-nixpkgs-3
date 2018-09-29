From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] otcl: init at 1.14
Date: Sat, 29 Sep 2018 13:27:04 +0000
Message-ID: <47524.patch.bda6b23df0bf@nixpkgs.nixlore.dev>
In-Reply-To: <47524@nixpkgs.nixlore.dev>
References: <47524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47524/commits/bda6b23df0bf6d3a8d6783885cf7bc062ec2f59b
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/otcl/default.nix | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/otcl/default.nix

diff --git a/pkgs/development/libraries/otcl/default.nix b/pkgs/development/libraries/otcl/default.nix
new file mode 100644
index 000000000000..7370488637f2
--- /dev/null
+++ b/pkgs/development/libraries/otcl/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, autoreconfHook, xlibs, tk, tcl }:
+stdenv.mkDerivation rec {
+  version = "1.14";
+  name = "otcl-${version}";
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/otcl-tclcl/files/OTcl/${version}/otcl-src-${version}.tar.gz";
+    sha256 = "0sdrhavrg9v0wms8a7g8rgmfr80j4j5dr23kshm0hzndgkaawi66";
+  };
+
+  CFLAGS = "-DUSE_INTERP_ERRORLINE -DUSE_INTERP_RESULT";
+
+  postPatch = ''
+    substituteInPlace conf/configure.in.tk \
+      --replace 'TK_H_PLACES_D="$d' 'TK_H_PLACES_D="${tk.dev}/include'
+  '';
+
+  nativeBuildInputs = [ autoreconfHook xlibs.libX11 xlibs.libXt ];
+
+  configureFlags = [
+    "--with-tcl=${tcl}"
+    "--with-tcl-ver=${tcl.release}"
+    "--with-tk=${tk}"
+    "--with-tk-ver=${tk.release}"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "An extension to Tcl/Tk for object-oriented programming";
+    homepage = http://otcl-tclcl.sourceforge.net/otcl/;
+    license = licenses.free;
+    maintainers = [ maintainers.pschuprikov ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b8b440e6bb7..606a14c269ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11540,6 +11540,8 @@ with pkgs;
   osinfo-db = callPackage ../data/misc/osinfo-db { };
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
+  otcl = callPackage ../development/libraries/otcl { };
+
   p11-kit = callPackage ../development/libraries/p11-kit { };
 
   paperkey = callPackage ../tools/security/paperkey { };
