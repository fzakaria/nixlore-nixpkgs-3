From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libprelude: init at 4.1.0
Date: Mon, 15 Jan 2018 06:42:51 +0000
Message-ID: <33886.patch.ca243391b55b@nixpkgs.nixlore.dev>
In-Reply-To: <33886@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886/commits/ca243391b55b7cdcd17940da83b51ad0a665e9b2
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libprelude/default.nix          | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/libraries/libprelude/default.nix

diff --git a/pkgs/development/libraries/libprelude/default.nix b/pkgs/development/libraries/libprelude/default.nix
new file mode 100644
index 000000000000..16eb36459a09
--- /dev/null
+++ b/pkgs/development/libraries/libprelude/default.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, fetchurl
+, pkgconfig
+, bison
+, flex
+, gnutls
+, lua
+, perl
+, python
+, ruby
+, swig
+}:
+
+let
+
+in
+stdenv.mkDerivation rec {
+  name = "libprelude-${version}";
+  version = "4.1.0";
+
+  src = fetchurl {
+    url = "https://www.prelude-siem.org/attachments/download/831/libprelude-4.1.0.tar.gz";
+    sha256 = "0bana4wq4n64i90pxjljksi34yvvja8pib86qq1nj4y45zp5pvi1";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+    pkgconfig
+    swig
+  ];
+
+  buildInputs = [
+    gnutls
+  ];
+
+  propagatedBuildInputs = [
+    lua
+    perl
+    python
+    ruby
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ];
+
+  installFlags = [
+    "PRELUDE_SPOOL_DIR=\${TMPDIR}"
+    "PRELUDE_CONFIG_DIR=\${out}/etc"
+    "localstatedir=\${TMPDIR}"
+    "sysconfdir=\${out}/etc"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://www.prelude-siem.org/projects/libprelude;
+    description = "IDMEF transport library used by all Prelude agents";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57497c7ae44a..00cdaf06feae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3260,6 +3260,8 @@ with pkgs;
 
   libpointmatcher = callPackage ../development/libraries/libpointmatcher { };
 
+  libprelude = callPackage ../development/libraries/libprelude { };
+
   libtorrent = callPackage ../tools/networking/p2p/libtorrent { };
 
   libmpack = callPackage ../development/libraries/libmpack { };
