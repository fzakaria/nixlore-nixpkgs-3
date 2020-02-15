From: "Brett L" <btlvr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crc-reveng: init at 2.1.0
Date: Sat, 15 Feb 2020 20:04:43 +0000
Message-ID: <80199.patch.f5e5a484607b@nixpkgs.nixlore.dev>
In-Reply-To: <80199@nixpkgs.nixlore.dev>
References: <80199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80199/commits/f5e5a484607b1359ac2ca463418d1a9362ea48c8
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/crc-reveng/default.nix | 30 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/crc-reveng/default.nix

diff --git a/pkgs/tools/security/crc-reveng/default.nix b/pkgs/tools/security/crc-reveng/default.nix
new file mode 100644
index 000000000000..5f7789e645fa
--- /dev/null
+++ b/pkgs/tools/security/crc-reveng/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+  pname = "crc-reveng";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/reveng/${version}/reveng-${version}.tar.xz";
+    sha256 = "0d13w6xp47zdsz8x2sxm1708i6h0bis1q5b49bbw032mwk8jpklx";
+  };
+
+  patchPhase = ''
+    substituteInPlace config.h --replace "BMP_BIT   32" "BMP_BIT 64"
+    substituteInPlace config.h --replace "BMP_SUB   16" "BMP_SUB 32"
+  '';
+
+  buildPhase = "make";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./reveng $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Arbitrary-precision CRC calculator and algorithm finder";
+    homepage = "http://reveng.sourceforge.net/";
+    maintainers = with maintainers; [ btlvr ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383c9b1d30ce..1212eec63e87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -855,6 +855,8 @@ in
 
   crc32c = callPackage ../development/libraries/crc32c { };
 
+  crc-reveng = callPackage ../tools/security/crc-reveng { };
+
   cue = callPackage ../development/tools/cue { };
 
   deskew = callPackage ../applications/graphics/deskew { };
