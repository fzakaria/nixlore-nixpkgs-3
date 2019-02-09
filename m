From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] xlog: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:18 +0000
Message-ID: <55483.patch.d2229ea7dea1@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/d2229ea7dea1c503aec00f415aca95e049a1886e
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xlog/default.nix  | 28 ------------------------
 pkgs/applications/radio/xlog/default.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 29 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/misc/xlog/default.nix
 create mode 100644 pkgs/applications/radio/xlog/default.nix

diff --git a/pkgs/applications/misc/xlog/default.nix b/pkgs/applications/misc/xlog/default.nix
deleted file mode 100644
index 7b9cf0a4ee55..000000000000
--- a/pkgs/applications/misc/xlog/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchurl, glib, gtk2, pkgconfig, hamlib }:
-stdenv.mkDerivation rec {
-  pname = "xlog";
-  version = "2.0.17";
-
-  src = fetchurl {
-    url = "https://download.savannah.gnu.org/releases/xlog/${pname}-${version}.tar.gz";
-    sha256 = "0vmn8518zk7qk1mbp1h8dm0f8fx0z0jvmy42c1n15il714lj7vsl";
-  };
-
-  buildInputs = [ glib pkgconfig gtk2 hamlib ];
-
-  meta = with stdenv.lib; {
-    description = "An amateur radio logging program";
-    longDescription =
-      '' Xlog is an amateur radio logging program.
-         It supports cabrillo, ADIF, trlog (format also used by tlf),
-         and EDI (ARRL VHF/UHF contest format) and can import twlog, editest and OH1AA logbook files.
-         Xlog is able to do DXCC lookups and will display country information, CQ and ITU zone,
-         location in latitude and longitude and distance and heading in kilometers or miles,
-         both for short and long path.
-      '';
-    homepage = https://www.nongnu.org/xlog;
-    maintainers = [ maintainers.mafo ];
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/radio/xlog/default.nix b/pkgs/applications/radio/xlog/default.nix
new file mode 100644
index 000000000000..7b9cf0a4ee55
--- /dev/null
+++ b/pkgs/applications/radio/xlog/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, glib, gtk2, pkgconfig, hamlib }:
+stdenv.mkDerivation rec {
+  pname = "xlog";
+  version = "2.0.17";
+
+  src = fetchurl {
+    url = "https://download.savannah.gnu.org/releases/xlog/${pname}-${version}.tar.gz";
+    sha256 = "0vmn8518zk7qk1mbp1h8dm0f8fx0z0jvmy42c1n15il714lj7vsl";
+  };
+
+  buildInputs = [ glib pkgconfig gtk2 hamlib ];
+
+  meta = with stdenv.lib; {
+    description = "An amateur radio logging program";
+    longDescription =
+      '' Xlog is an amateur radio logging program.
+         It supports cabrillo, ADIF, trlog (format also used by tlf),
+         and EDI (ARRL VHF/UHF contest format) and can import twlog, editest and OH1AA logbook files.
+         Xlog is able to do DXCC lookups and will display country information, CQ and ITU zone,
+         location in latitude and longitude and distance and heading in kilometers or miles,
+         both for short and long path.
+      '';
+    homepage = https://www.nongnu.org/xlog;
+    maintainers = [ maintainers.mafo ];
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6c15980c7dc..8f8e009406ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23124,7 +23124,7 @@ in
 
   xlayoutdisplay = callPackage ../tools/X11/xlayoutdisplay { };
 
-  xlog = callPackage ../applications/misc/xlog { };
+  xlog = callPackage ../applications/radio/xlog { };
 
   xmagnify = callPackage ../tools/X11/xmagnify { };
 
