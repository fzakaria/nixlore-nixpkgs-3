From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ndn-repo-ng: init at 05zv7i
Date: Wed, 28 Jun 2017 07:17:09 +0000
Message-ID: <26923.patch.3cea5a49a60f@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/3cea5a49a60f6f7ab1683e82899c816406a4b882
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repo-ng: Fix up name and pick a working revision.

And use fetchFromGitHub too.
---
 .../networking/named-data/repo-ng/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/networking/named-data/repo-ng/default.nix

diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
new file mode 100644
index 000000000000..102c0ac92fa3
--- /dev/null
+++ b/pkgs/tools/networking/named-data/repo-ng/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, openssl, doxygen, boost, sqlite, pkgconfig,
+  python, pythonPackages, libpcap, ndn-cxx }:
+let
+  version = "42290b";
+in
+stdenv.mkDerivation {
+  name = "repo-ng-0.1-${version}";
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "repo-ng";
+    rev = "42290b2b12b06ccbb028f04367f016f924f213e3";
+    sha256 = "0xlgc6ahswpjq1fbxs5kr7xh0ilbkz7vpwaildd8fcglvi2814yn";
+  };
+  buildInputs = [ libpcap openssl doxygen boost sqlite pkgconfig
+                  python pythonPackages.sphinx ndn-cxx ];
+  preConfigure = ''
+    patchShebangs waf
+    ./waf configure \
+      --boost-includes=${boost.dev}/include \
+      --boost-libs=${boost.out}/lib \
+      --with-tests \
+      --prefix=$out
+  '';
+  buildPhase = ''
+    ./waf
+  '';
+  # The tests can run but may fail. ~ C.
+  doCheck = false;
+  checkPhase = ''
+    build/unit-tests
+  '';
+  installPhase = ''
+    ./waf install
+  '';
+  # NB: Outputs not split because there's only binaries in the output. ~ C.
+  meta = with stdenv.lib; {
+    homepage = "http://named-data.net/";
+    description = "Named Data Neworking (NDN) Repo";
+    license = licenses.gpl3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ maintainers.MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53e4640f2035..3dd5654eff50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11360,6 +11360,7 @@ in
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
   nfd = callPackage ../servers/named-data/nfd { };
   ndn-tools = callPackage ../tools/networking/named-data/ndn-tools { };
+  repo-ng = callPackage ../tools/networking/named-data/repo-ng { };
 
   cddlib = callPackage ../development/libraries/cddlib {};
 
