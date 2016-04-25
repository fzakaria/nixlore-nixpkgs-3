From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: fix chrooted build, workaround 491f7f017c4dd (cmake: set LIBDIR and INCLUDEDIR for multiple outputs)
Date: Mon, 25 Apr 2016 21:39:15 +0000
Message-ID: <14989.patch.088601cb51c5@nixpkgs.nixlore.dev>
In-Reply-To: <14989@nixpkgs.nixlore.dev>
References: <14989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14989/commits/088601cb51c5c3126f7051aa54baee2a162231d2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 583ba397487c..94572301dd29 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -12,8 +12,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake pkgconfig python libX11 libXpm libXft libXext zlib lzma ];
 
+  preConfigure = ''
+    patchShebangs build/unix/
+  '';
+
   cmakeFlags = [
     "-Drpath=ON"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
   ++ stdenv.lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${stdenv.cc.libc}/include";
 
