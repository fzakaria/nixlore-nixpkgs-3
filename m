From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] serf: enable structuredAttrs
Date: Thu, 17 Dec 2026 18:30:25 +0000
Message-ID: <603879.patch.3ea83ca8467e@nixpkgs.nixlore.dev>
In-Reply-To: <603879@nixpkgs.nixlore.dev>
References: <603879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603879/commits/3ea83ca8467eb8f79ad743f9879c54e2735d1ea5
X-GitHub-Login: SFrijters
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
