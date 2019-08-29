From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] lsquic: Init at 2.7.2
Date: Thu, 29 Aug 2019 00:44:33 +0000
Message-ID: <67664.patch.b54bef2e0af1@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/b54bef2e0af10825bbafc8ce66353e76c53d0526
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lsquic/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/lsquic/default.nix

diff --git a/pkgs/development/libraries/lsquic/default.nix b/pkgs/development/libraries/lsquic/default.nix
new file mode 100644
index 000000000000..9f76eb406cfb
--- /dev/null
+++ b/pkgs/development/libraries/lsquic/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchgit, fetchFromGitHub, cmake, pkgconfig, zlib, perl, libevent, boringssl }:
+let
+  boringssl' = boringssl.overrideAttrs (old: {
+    version = "49de1fc2910524c888866c7e2b0db1ba8af2a530";
+    src = fetchgit {
+      url    = "https://boringssl.googlesource.com/boringssl";
+      rev    = "49de1fc2910524c888866c7e2b0db1ba8af2a530";
+      sha256 = "1yw6mxy2va4r41z00k0x0x5r4jkd1bhfcnkb0x9ibfda2qzlzw43";
+    };
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "lsquic";
+  version = "2.7.2";
+  src = fetchFromGitHub {
+    owner = "litespeedtech";
+    repo = "lsquic";
+    rev = "v${version}";
+    sha256 = "1kkb32svbi493f9wlwc9wbg2ydq1kr0gjpalmp39ngf18lv20bad";
+    fetchSubmodules = true;
+  };
+  postPatch = ''
+    patchShebangs src/liblsquic/gen-verstrs.pl
+  '';
+  cmakeFlags = [
+    "-DBORINGSSL_DIR=${boringssl'}"
+    "-DZLIB_LIB=${zlib}/lib/libz.so"
+    "-DEVENT_LIB=${libevent}/lib/libevent.so"
+    "-DBORINGSSL_LIB_ssl=${boringssl'}/lib/libssl.a"
+    "-DBORINGSSL_LIB_crypto=${boringssl'}/lib/libcrypto.a"
+  ];
+  nativeBuildInputs = [ cmake pkgconfig perl ];
+  buildInputs = [ boringssl' zlib libevent ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/include $out/lib
+
+    mv {echo,http,md5}_{client,server} $out/bin
+    mv ../include/*.h $out/include
+    mv src/liblsquic/liblsquic.a $out/lib
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5547bee46910..1aa0d6c6706c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4803,6 +4803,8 @@ in
 
   lshw = callPackage ../tools/system/lshw { };
 
+  lsquic = callPackage ../development/libraries/lsquic { };
+
   ltris = callPackage ../games/ltris { };
 
   lv = callPackage ../tools/text/lv { };
