From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] sideswap: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:39 +0000
Message-ID: <593662.patch.023d0873a249@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/023d0873a249937bab696a461c21b0a19e62da80
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144139.ix6hrFFBaDSLbdNIl6bb-_C3b75Hq1yZaWNd6EUz0FU@z>

---
 pkgs/by-name/si/sideswap/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index 188d1b89a4db..b57b8d21f0b0 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -35,13 +35,12 @@ flutter347.buildFlutterApplication (finalAttrs: {
   gitHashes = lib.importJSON ./git-hashes.json;
 
   # Provide OpenGL and libsideswap_client.so for the Flutter application.
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libsideswap-client
-      ]
-    }
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ libsideswap-client ])
+  ];
 
   # Install icons.
   postInstall = ''
