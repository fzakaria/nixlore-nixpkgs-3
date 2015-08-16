From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-app: init at git 2015/08/16
Date: Sun, 16 Aug 2015 09:58:46 +0000
Message-ID: <9277.patch.4e7d842e2227@nixpkgs.nixlore.dev>
In-Reply-To: <9277@nixpkgs.nixlore.dev>
References: <9277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9277/commits/4e7d842e222749e56362e53dc794ca4677201091
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: You have to include setuidPrograms [ "xdg-app-helper" ]
      in your NixOS configuration.
---
 pkgs/os-specific/linux/xdg-app/default.nix | 29 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/os-specific/linux/xdg-app/default.nix

diff --git a/pkgs/os-specific/linux/xdg-app/default.nix b/pkgs/os-specific/linux/xdg-app/default.nix
new file mode 100644
index 000000000000..659501b6d5c9
--- /dev/null
+++ b/pkgs/os-specific/linux/xdg-app/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, autoreconfHook, pkgconfig, libcap, ostree, glib, libsoup
+, libseccomp, libgsystem }:
+
+stdenv.mkDerivation rec {
+  name = "xdg-app-2015-08-15";
+
+  src = fetchgit {
+    url = "https://github.com/alexlarsson/xdg-app";
+    rev = "4f73eaf10b7059fa81ed489bb9f0798d03f4f7ce";
+    sha256 = "1j82ykiah4rdrpjc7k90xal4vwpgjp2bmna2bv7vqijc88y0d1kx";
+  };
+
+  patchPhase = ''
+    substituteInPlace Makefile.am --replace "-DHELPER=\\\"\$(bindir)/xdg-app-helper" "-DHELPER=\\\"/var/setuid-wrappers/xdg-app-helper"
+    sed -e 's,$(libglnx_srcpath),'libglnx,g < libglnx/Makefile-libglnx.am >libglnx/Makefile-libglnx.am.inc
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ libcap ostree glib libsoup libseccomp libgsystem ];
+
+  configureFlags = [ "--disable-documentation" ];
+
+  meta = {
+    description = "xdg-app";
+    homepage = "https://wiki.gnome.org/Projects/SandboxedApps";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53f2197069aa..378b73c149cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3408,6 +3408,8 @@ let
 
   xbrightness = callPackage ../tools/X11/xbrightness { };
 
+  xdg-app = callPackage ../os-specific/linux/xdg-app { };
+
   xsettingsd = callPackage ../tools/X11/xsettingsd { };
 
   xsensors = callPackage ../os-specific/linux/xsensors { };
