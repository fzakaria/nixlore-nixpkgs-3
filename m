From: "Joe Doyle" <joethedoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add csfml package
Date: Sat, 23 Dec 2017 03:33:56 +0000
Message-ID: <33000.patch.e9cd3c62c1e2@nixpkgs.nixlore.dev>
In-Reply-To: <33000@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000/commits/e9cd3c62c1e26ec431ef46b8c73e4db6986645b9
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csfml/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/csfml/default.nix

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
new file mode 100644
index 000000000000..1c91a4828957
--- /dev/null
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, cmake, sfml }:
+
+let
+  version = "2.4";
+in
+
+stdenv.mkDerivation rec {
+  name = "csfml-${version}";
+  src = fetchurl {
+    url = "https://github.com/SFML/CSFML/archive/${version}.tar.gz";
+    sha256 = "4e3d9a03afafbd3a507c39457a7619b68616ec79e870b975e09665e924f9c4c6";
+  };
+  #preInstall = "echo 'SFML dir:' '${sfml}'";
+  buildInputs = [ cmake sfml ];
+  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
+                 "-DSFML_INSTALL_PKGCONFIG_FILES=yes"
+                 ];
+  meta = with stdenv.lib; {
+    homepage = http://www.sfml-dev.org/;
+    description = "Simple and fast multimedia library";
+    longDescription = ''
+      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
+      It provides access to windowing, graphics, audio and network.
+      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
+    '';
+    license = licenses.zlib;
+    maintainers = [ maintainers.astsmtl ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4cd2fbe579a..a8f58c467bbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10826,6 +10826,7 @@ with pkgs;
   simp_le = callPackage ../tools/admin/simp_le { };
 
   sfml = callPackage ../development/libraries/sfml { };
+  csfml = callPackage ../development/libraries/csfml { };
 
   shapelib = callPackage ../development/libraries/shapelib { };
 
