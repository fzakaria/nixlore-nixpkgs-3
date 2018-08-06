From: "Taha" <lsdjkflfdskj@dlksjdljkfds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtrigger: init at v0.002
Date: Mon, 06 Aug 2018 03:27:48 +0000
Message-ID: <44532.patch.d50f220c8594@nixpkgs.nixlore.dev>
In-Reply-To: <44532@nixpkgs.nixlore.dev>
References: <44532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44532/commits/d50f220c85947e4eb79418898372db689cf4d0ab
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add xtrigger program
---
 pkgs/tools/X11/xtrigger/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/X11/xtrigger/default.nix

diff --git a/pkgs/tools/X11/xtrigger/default.nix b/pkgs/tools/X11/xtrigger/default.nix
new file mode 100644
index 000000000000..3fba207e4498
--- /dev/null
+++ b/pkgs/tools/X11/xtrigger/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, libX11 }:
+
+stdenv.mkDerivation rec {
+  name = "xtrigger-${version}";
+  version = "0.002";
+
+  src = fetchurl {
+    url = "https://github.com/tgharib/xtrigger/archive/${version}.tar.gz";
+    sha256 = "5bb866b45c592a96787ba950cb63b28f1dc45afc6cc941b1994c2798e1e68d57";
+  };
+
+  buildInputs = [ libX11 ];
+  installFlags = [ "DESTDIR=$(out)" ]; 
+
+  postPatch = ''
+    substituteInPlace Makefile --replace "/usr" "/"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An X window monitor and automater";
+    longDescription = "xtrigger monitors windows created by xserver and executes a command once a window 'event' is triggered.";
+    homepage = https://github.com/richard-dp/xtrigger/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.taha ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd7deeae47fc..ca8562826b9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5858,6 +5858,8 @@ with pkgs;
 
   xsensors = callPackage ../os-specific/linux/xsensors { };
 
+  xtrigger = callPackage ../tools/X11/xtrigger {};
+
   xcruiser = callPackage ../applications/misc/xcruiser { };
 
   xxkb = callPackage ../applications/misc/xxkb { };
