From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fig2dev: New expression
Date: Wed, 27 Dec 2017 23:39:21 +0000
Message-ID: <33120.patch.384cbdf88ec9@nixpkgs.nixlore.dev>
In-Reply-To: <33120@nixpkgs.nixlore.dev>
References: <33120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33120/commits/384cbdf88ec902b1306f6007034a73871f8f4b37
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/fig2dev/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix         |  3 +++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/graphics/fig2dev/default.nix

diff --git a/pkgs/tools/graphics/fig2dev/default.nix b/pkgs/tools/graphics/fig2dev/default.nix
new file mode 100644
index 000000000000..489583f2fb3f
--- /dev/null
+++ b/pkgs/tools/graphics/fig2dev/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl, zlib, libjpeg, libpng, xorg }:
+
+stdenv.mkDerivation rec {
+  name = "fig2dev-3.2.6a";
+  src = fetchurl {
+    url = https://sourceforge.net/projects/mcj/files/fig2dev-3.2.6a.tar.xz;
+    sha256 = "19v72vvlri064s5f7s7id51m8nxn9gajvs4y36rv8ggqlkcs6qay";
+  };
+
+  buildInputs = [ zlib libjpeg libpng xorg.libXpm ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac97b71d91bf..d8d21f760672 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5091,6 +5091,9 @@ with pkgs;
   transfig = callPackage ../tools/graphics/transfig {
     libpng = libpng12;
   };
+  fig2dev = callPackage ../tools/graphics/fig2dev {
+    libpng = libpng12;
+  };
 
   truecrypt = callPackage ../applications/misc/truecrypt {
     stdenv = overrideInStdenv stdenv [ useOldCXXAbi ];
