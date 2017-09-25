From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libgestures: init at 2016-05-20
Date: Mon, 25 Sep 2017 21:41:39 +0000
Message-ID: <29788.patch.3f72fb6db4cc@nixpkgs.nixlore.dev>
In-Reply-To: <29788@nixpkgs.nixlore.dev>
References: <29788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29788/commits/3f72fb6db4cc01b01997e452dbd4cd39ddec48fb
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libgestures/default.nix         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/libgestures/default.nix

diff --git a/pkgs/development/libraries/libgestures/default.nix b/pkgs/development/libraries/libgestures/default.nix
new file mode 100644
index 000000000000..6b3351292e8b
--- /dev/null
+++ b/pkgs/development/libraries/libgestures/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, fetchFromGitHub, glib, jsoncpp, pkgconfig }:
+
+stdenv.mkDerivation {
+  name = "libgestures-2016-05-20";
+
+  src = fetchFromGitHub {
+    owner = "GalliumOS";
+    repo = "libgestures";
+    rev = "3b6a3558ea390d345022ace5b187a7212f041d86";
+    sha256 = "1nxr3nxf2kzp90lqbhx2qmb52yxgd7q5ds8yzi4hll91wcx8by6l";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ glib jsoncpp ];
+
+  preConfigure = ''
+    sed -i "1i#include <cmath>" include/gestures/include/finger_metrics.h
+    substituteInPlace Makefile --replace /usr/include include
+  '';
+
+  installPhase = ''
+    make DESTDIR=$out/ LIBDIR=lib install
+  '';
+}
