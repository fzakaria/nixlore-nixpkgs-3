From: "Arvin Moezzi" <moezzia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add residualvm (v0.1.1)
Date: Fri, 25 Oct 2013 11:24:25 +0000
Message-ID: <1117.patch.43362aef59ae@nixpkgs.nixlore.dev>
In-Reply-To: <1117@nixpkgs.nixlore.dev>
References: <1117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1117/commits/43362aef59ae324cd4ec36bc588c05bf75589434
X-GitHub-Login: urv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ResidualVM is a interpreter for LucasArts' Lua-based 3D adventure
games like Grim Fandango.
---
 pkgs/games/residualvm/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  4 ++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/games/residualvm/default.nix

diff --git a/pkgs/games/residualvm/default.nix b/pkgs/games/residualvm/default.nix
new file mode 100644
index 000000000000..ea2e77d2e9e8
--- /dev/null
+++ b/pkgs/games/residualvm/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, SDL, zlib, libmpeg2, libmad, libogg, libvorbis, flac, alsaLib
+, openglSupport ? false, mesa ? null
+}:
+
+assert openglSupport -> mesa != null;
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec { 
+  version = "0.1.1";
+  name = "residualvm-${version}";
+
+  src = fetchurl { 
+    url = "http://prdownloads.sourceforge.net/residualvm/residualvm-${version}-sources.tar.bz2";
+    sha256 = "99c419b13885a49bdfc10a50a3a6000fd1ba9504f6aae04c74b840ec6f57a963";
+  };
+
+  buildInputs = [ stdenv SDL zlib libmpeg2 libmad libogg libvorbis flac alsaLib ] ++ 
+     optional openglSupport [ mesa ]; 
+
+  configureFlags="--enable-all-engines";
+
+  meta = {
+    description = "ResidualVM is a interpreter for LucasArts' Lua-based 3D adventure games.";
+    homepage = http://residualvm.org/;
+    licencse = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54e7359722a5..83b0e0733db1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9303,6 +9303,10 @@ let
 
   scummvm = callPackage ../games/scummvm { };
 
+  residualvm = callPackage ../games/residualvm { 
+    openglSupport = mesaSupported; 
+  };
+
   scorched3d = callPackage ../games/scorched3d { };
 
   sdlmame = callPackage ../games/sdlmame { };
