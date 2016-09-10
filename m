From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libjaylink: init at 0.1.0
Date: Sat, 10 Sep 2016 19:46:04 +0000
Message-ID: <18492.patch.ef2cd3bbc55d@nixpkgs.nixlore.dev>
In-Reply-To: <18492@nixpkgs.nixlore.dev>
References: <18492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18492/commits/ef2cd3bbc55d9ab59f37e719ad5c3d011f446d7f
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/libjaylink/default.nix         | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/misc/libjaylink/default.nix

diff --git a/pkgs/development/tools/misc/libjaylink/default.nix b/pkgs/development/tools/misc/libjaylink/default.nix
new file mode 100644
index 000000000000..faf52b5610d0
--- /dev/null
+++ b/pkgs/development/tools/misc/libjaylink/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchgit, autoreconfHook, pkgconfig, libusb }:
+stdenv.mkDerivation {
+  name = "libjaylink-0.1.0";
+
+  src = fetchgit {
+    url = "git://git.zapb.de/libjaylink.git";
+    rev = "aee8ed0d9449a2157b1f19ba1a0de0992593d803";
+    sha256 = "1qjy8zis7pz070z54fjrrjb8il76rxdc4s61qx6gr8wdanrspldg";
+  };
+
+  buildInputs = [ autoreconfHook pkgconfig libusb ];
+
+  meta = {
+    description = "Shared library written in C to access SEGGER J-Link and compatible devices";
+    homepage = http://git.zapb.de/libjaylink.git;
+    license = stdenv.lib.licenses.gpl2plus;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ elitak ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85e1336deb45..a04ba6fe52ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16784,6 +16784,8 @@ in
   libjack2 = jack2Full.override { prefix = "lib"; };
   libjack2-git = callPackage ../misc/jackaudio/git.nix { };
 
+  libjaylink = callPackage ../development/tools/misc/libjaylink { };
+
   keynav = callPackage ../tools/X11/keynav { };
 
   lilypond = callPackage ../misc/lilypond { guile = guile_1_8; };
