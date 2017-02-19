From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/50] Revert "Remove kde4.psi"
Date: Sun, 19 Feb 2017 00:47:13 +0000
Message-ID: <22977.patch.0f5dbc385497@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/0f5dbc3854974c8a89b1f6f86d357781e5d99bca
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c2fcc909cb42d9aaa456d211f9c68cc24f4ef804.

- Upstream development is ongoing; we will keep psi for now to preserve
  continuity.
---
 .../instant-messengers/psi/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/psi/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/psi/default.nix b/pkgs/applications/networking/instant-messengers/psi/default.nix
new file mode 100644
index 000000000000..7fabfa5f7722
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/psi/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, enchant, qt4, zlib, sox, libX11, xproto, libSM
+, libICE, qca2, pkgconfig, callPackage, which, glib
+, libXScrnSaver, scrnsaverproto
+}:
+
+stdenv.mkDerivation rec {
+  name = "psi-0.15";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/psi/${name}.tar.bz2";
+    sha256 = "593b5ddd7934af69c245afb0e7290047fd7dedcfd8765baca5a3a024c569c7e6";
+  };
+
+  buildInputs =
+    [ enchant qt4 zlib sox libX11 xproto libSM libICE
+      qca2 pkgconfig which glib scrnsaverproto libXScrnSaver
+    ];
+
+  NIX_CFLAGS_COMPILE="-I${qca2}/include/QtCrypto";
+
+  NIX_LDFLAGS="-lqca";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Psi, an XMPP (Jabber) client";
+    maintainers = [ stdenv.lib.maintainers.raskin ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c4221a51509..4959cc0b53e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16720,6 +16720,7 @@ with pkgs;
         krusader = callPackage ../applications/misc/krusader { };
 
         massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
+        psi = callPackage ../applications/networking/instant-messengers/psi { };
 
         telepathy = callPackage ../applications/networking/instant-messengers/telepathy/kde {};
 
