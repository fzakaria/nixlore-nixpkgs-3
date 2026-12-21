From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] serf: enable structuredAttrs
Date: Mon, 21 Dec 2026 21:34:09 +0000
Message-ID: <605724.patch.78836fef4a35@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/78836fef4a351ea494ed4da2cc4787032327b437
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serf/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/serf/package.nix b/pkgs/by-name/se/serf/package.nix
index 75dd43a1357b..1cc5192ae3b5 100644
--- a/pkgs/by-name/se/serf/package.nix
+++ b/pkgs/by-name/se/serf/package.nix
@@ -48,19 +48,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   prefixKey = "PREFIX=";
 
-  preConfigure = ''
-    appendToVar sconsFlags "APR=$(echo ${apr.dev}/bin/*-config)"
-    appendToVar sconsFlags "APU=$(echo ${aprutil.dev}/bin/*-config)"
-    appendToVar sconsFlags "CC=$CC"
-    appendToVar sconsFlags "OPENSSL=${openssl}"
-    appendToVar sconsFlags "ZLIB=${zlib}"
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isCygwin) ''
-    appendToVar sconsFlags "GSSAPI=${libkrb5.dev}"
-  '';
+  sconsFlags = [
+    "APR=${apr.dev}/bin/apr-1-config"
+    "APU=${aprutil.dev}/bin/apu-1-config"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "OPENSSL=${openssl}"
+    "ZLIB=${zlib}"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isCygwin) [
+    "GSSAPI=${libkrb5.dev}"
+  ];
 
   enableParallelBuilding = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "HTTP client library based on APR";
     homepage = "https://serf.apache.org/";
