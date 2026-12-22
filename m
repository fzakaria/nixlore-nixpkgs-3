From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] router: fix evaluation on Darwin
Date: Tue, 22 Dec 2026 10:59:45 +0000
Message-ID: <605948.patch.fc8886598d3b@nixpkgs.nixlore.dev>
In-Reply-To: <605948@nixpkgs.nixlore.dev>
References: <605948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605948/commits/fc8886598d3b4cbbb25727f642acc60b56c72645
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index db89a63bf305..63cb7b8f484b 100644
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
