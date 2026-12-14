From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/49] boost: drop old patch
Date: Mon, 14 Dec 2026 21:11:13 +0000
Message-ID: <602490.patch.00e4d54cfead@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/00e4d54cfead0bd4fd602adf9d5f74e6ce91b646
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211113.rUloPsT0Yodp0GL0j1BlUiFTcuI6thu-810T4RVOD3A@z>

The version it was applied to is no longer in tree.
---
 pkgs/development/libraries/boost/generic.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index b33d31a5f3d4..2ac140882b3b 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -182,11 +182,6 @@ stdenv.mkDerivation {
     ]
 
     ++ lib.optional (lib.versionAtLeast version "1.88") ./cmake-paths-188.patch
-    ++ lib.optional (version == "1.77.0") (fetchpatch {
-      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
-      relative = "include";
-      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
-    })
     # Fixes ABI detection
     ++ lib.optional (version == "1.83.0") (fetchpatch {
       url = "https://github.com/boostorg/context/commit/6fa6d5c50d120e69b2d8a1c0d2256ee933e94b3b.patch";
