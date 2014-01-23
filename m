From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx: add version 2.0alpha5
Date: Thu, 23 Jan 2014 19:11:34 +0000
Message-ID: <1577.patch.2d0b346b8317@nixpkgs.nixlore.dev>
In-Reply-To: <1577@nixpkgs.nixlore.dev>
References: <1577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1577/commits/2d0b346b8317358e0048f85f017088a8de8f9ea6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/2.0alpha5.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/misc/keepassx/2.0alpha5.nix

diff --git a/pkgs/applications/misc/keepassx/2.0alpha5.nix b/pkgs/applications/misc/keepassx/2.0alpha5.nix
new file mode 100644
index 000000000000..6d54032bb385
--- /dev/null
+++ b/pkgs/applications/misc/keepassx/2.0alpha5.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, cmake, libgcrypt, qt4, xlibs, ... }:
+
+stdenv.mkDerivation {
+  name = "keepassx-2.0alpha5";
+  src = fetchurl {
+    url = "https://github.com/keepassx/keepassx/archive/2.0-alpha5.tar.gz";
+    sha256 = "1vxj306zhrr38mvsy3vpjlg6d0xwlcvsi3l69nhhwzkccsc4smfm";
+  };
+
+  buildInputs = [ cmake libgcrypt qt4 xlibs.libXtst ];
+
+  meta = {
+    description = "Qt password manager compatible with its Win32 and Pocket PC versions";
+    homepage = http://www.keepassx.org/;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [qknight];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f7de5e46735..4fe1f4ee4a64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7708,6 +7708,7 @@ let
   evopedia = callPackage ../applications/misc/evopedia { };
 
   keepassx = callPackage ../applications/misc/keepassx { };
+  keepassx_2 = callPackage ../applications/misc/keepassx/2.0alpha5.nix { };
 
   inherit (gnome3) evince;
   evolution_data_server = gnome3.evolution_data_server;
