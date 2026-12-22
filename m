From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] router: fix evaluation on Darwin
Date: Tue, 22 Dec 2026 10:59:45 +0000
Message-ID: <605948.patch.7d5f2dd9b1d5@nixpkgs.nixlore.dev>
In-Reply-To: <605948@nixpkgs.nixlore.dev>
References: <605948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605948/commits/7d5f2dd9b1d54967e6229a5114a5d2d488e23a41
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index b9a93a4b3018..f4aafb68bed0 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -37,13 +37,16 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
-    elfutils
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     rust-jemalloc-sys
   ];
 
+  checkInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    elfutils
+  ];
+
   nativeCheckInputs = [
     cacert
     libredirect.hook
