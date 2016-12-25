From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/88] volume_key: init at 0.3.9
Date: Sun, 25 Dec 2016 06:10:05 +0000
Message-ID: <21403.patch.d910d2932ae3@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d910d2932ae3c97f974d83eea69a236a72315b5c
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the requirements of libblockdev.

I'm using "python" without specifying an explicit Python version, so
that it's easy to override the Python version via something like this:

  volume_key.override { inherit (python3Packages) python; }

Tested by building against i686-linux and x86_64-linux with Python 2.7
and Python 3.5.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/volume-key/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/volume-key/default.nix

diff --git a/pkgs/development/libraries/volume-key/default.nix b/pkgs/development/libraries/volume-key/default.nix
new file mode 100644
index 000000000000..c1471b999e1c
--- /dev/null
+++ b/pkgs/development/libraries/volume-key/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, pkgconfig, python, utillinux, glib
+, cryptsetup, nss, nspr, gnupg1orig, gpgme, gettext
+# Test requirements:
+, nssTools
+}:
+
+stdenv.mkDerivation rec {
+  name = "volume_key-${version}";
+  version = "0.3.9";
+
+  src = fetchurl {
+    url = "https://fedorahosted.org/releases/v/o/volume_key/${name}.tar.xz";
+    sha256 = "19hj0j8vdd0plp1wvw0yrb4i6j9y3lvp27hchp3cwspmkgz582j5";
+  };
+
+  postPatch = let
+    pkg = "python${stdenv.lib.optionalString (python.isPy3 or false) "3"}";
+  in ''
+    sed -i \
+      -e 's!/usr/include/python!${python}/include/python!' \
+      -e 's!-lpython[^ ]*!`pkg-config --ldflags ${pkg}`!' \
+      Makefile.*
+    sed -i -e '/^#include <config\.h>$/d' lib/libvolume_key.h
+  '';
+
+  buildInputs = [
+    pkgconfig python utillinux glib cryptsetup nss nspr gettext
+    # GnuPG 2 cannot receive passphrases from GPGME.
+    gnupg1orig (gpgme.override { useGnupg1 = true; })
+    # Test requirements:
+    nssTools
+  ];
+
+  doCheck = true;
+  preCheck = "export HOME=\"$(mktemp -d)\"";
+
+  meta = {
+    homepage = "https://fedorahosted.org/volume_key/";
+    description = "Library for manipulating storage volume encryption keys";
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 995c7f20017a..cf6a04e5bc97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9570,6 +9570,8 @@ in
 
   vmime = callPackage ../development/libraries/vmime { };
 
+  volume_key = callPackage ../development/libraries/volume-key { };
+
   vrpn = callPackage ../development/libraries/vrpn { };
 
   vsqlite = callPackage ../development/libraries/vsqlite { };
