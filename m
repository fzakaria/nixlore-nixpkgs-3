From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ndn-tools: init at 0.4
Date: Wed, 28 Jun 2017 07:17:08 +0000
Message-ID: <26923.patch.b4027abbe109@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/b4027abbe109d7dbc06cf88c4a928ee9c61235a3
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ndn-tools: use fetchFromGitHub
---
 .../named-data/ndn-tools/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/named-data/ndn-tools/default.nix

diff --git a/pkgs/tools/networking/named-data/ndn-tools/default.nix b/pkgs/tools/networking/named-data/ndn-tools/default.nix
new file mode 100644
index 000000000000..c93f552a7c9f
--- /dev/null
+++ b/pkgs/tools/networking/named-data/ndn-tools/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, openssl, boost, pkgconfig,
+  python, pythonPackages, libpcap, git, ndn-cxx }:
+let
+  version = "0.4";
+in stdenv.mkDerivation {
+  name = "ndn-tools-${version}";
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "ndn-tools";
+    rev = "ndn-tools-${version}";
+    sha256 = "19mrsbhv67ps3l2c8hds9d0gwjawpq1a3jnb917qqig0n6zs29vz";
+  };
+
+  buildInputs = [ libpcap openssl boost pkgconfig python pythonPackages.sphinx git ndn-cxx ];
+  preConfigure = ''
+    patchShebangs waf
+    ./waf configure \
+      --boost-includes=${boost.dev}/include \
+      --boost-libs=${boost.out}/lib \
+      --prefix=$out
+  '';
+  buildPhase = ''
+    ./waf
+  '';
+  installPhase = ''
+    ./waf install
+  '';
+  outputs = [ "out" "dev" "doc" ];
+  meta = with stdenv.lib; {
+    homepage = "http://named-data.net/";
+    description = "Named Data Neworking (NDN) Essential Tools";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62409598c378..53e4640f2035 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11359,6 +11359,7 @@ in
   # Named data networking (NDN) libraries and tooling.
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
   nfd = callPackage ../servers/named-data/nfd { };
+  ndn-tools = callPackage ../tools/networking/named-data/ndn-tools { };
 
   cddlib = callPackage ../development/libraries/cddlib {};
 
