From: "Jordi" <logann2019@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add hatari Atari St emulator.
Date: Mon, 22 Apr 2013 20:13:34 +0000
Message-ID: <480.patch.019472eaa34c@nixpkgs.nixlore.dev>
In-Reply-To: <480@nixpkgs.nixlore.dev>
References: <480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480/commits/019472eaa34c93186dbdbe4b18c90c1f566c700a
X-GitHub-Login: logann2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/hatari/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/misc/emulators/hatari/default.nix

diff --git a/pkgs/misc/emulators/hatari/default.nix b/pkgs/misc/emulators/hatari/default.nix
new file mode 100644
index 000000000000..a77bb1f89c9a
--- /dev/null
+++ b/pkgs/misc/emulators/hatari/default.nix
@@ -0,0 +1,19 @@
+{stdenv, fetchurl, zlib, SDL, cmake}:
+
+let
+  name = "hatari-1.6.2";
+in
+stdenv.mkDerivation {
+  inherit name; 
+  src = fetchurl {
+    url = "http://download.tuxfamily.org/hatari/1.6.2/${name}.tar.bz2";
+    sha256 = "0gqvfqqd0lg3hi261rwh6gi2b5kmza480kfzx43d4l49xcq09pi0";
+  };
+  buildInputs = [zlib SDL cmake];
+  meta = {
+    homepage = "http://hatari.tuxfamily.org/";
+    description = "Hatari is an Atari ST/STE/TT/Falcon emulator.";
+    license = "GPLv2+";
+    platforms = with stdenv.lib.platforms; all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60096ca007b5..89c26325fed1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8959,6 +8959,8 @@ let
 
   gxemul = callPackage ../misc/gxemul { };
 
+  hatari = callPackage ../misc/emulators/hatari { };
+
   hplip = callPackage ../misc/drivers/hplip { };
 
   # using the new configuration style proposal which is unstable
