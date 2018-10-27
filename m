From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] zstd: Split into multiple outputs
Date: Sat, 27 Oct 2018 17:18:51 +0000
Message-ID: <49294.patch.fe4c46ca669b@nixpkgs.nixlore.dev>
In-Reply-To: <49294@nixpkgs.nixlore.dev>
References: <49294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49294/commits/fe4c46ca669bf29492d46d445981222643219c17
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 85b2c280b8f7..32ba6ffabc01 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -14,10 +14,16 @@ stdenv.mkDerivation rec {
     owner = "facebook";
   };
 
+  outputs = [ "bin" "out" "dev" "man" ];
+
   buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
   makeFlags = [
     "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
+    "PREFIX=$(out)"
+    "BINDIR=$(bin)/bin"
+    "INCLUDEDIR=$(dev)/include"
+    "PKGCONFIGDIR=$(dev)/lib/pkgconfig"
   ];
 
   checkInputs = [ file ];
@@ -27,10 +33,6 @@ stdenv.mkDerivation rec {
       --replace 'MD5SUM="md5 -r"' 'MD5SUM="md5sum"'
   '';
 
-  installFlags = [
-    "PREFIX=$(out)"
-  ];
-
   preInstall = ''
     substituteInPlace programs/zstdgrep \
       --replace "=grep" "=${gnugrep}/bin/grep" \
