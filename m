From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cdxgen: 13.7.0 -> 13.12.0
Date: Thu, 31 Dec 2026 09:48:51 +0000
Message-ID: <609763.patch.23e5681081dd@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/23e5681081ddfeb6221cc0d12126612a8561911f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/cd/cdxgen/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 8603f061a58d..407102057ac8 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "13.7.0";
+  version = "13.12.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cdxgen";
     repo = "cdxgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eb16kAfv0V3qK53DzTZywhIsGm0WaaZq55Xbr0UnZ08=";
+    hash = "sha256-q5KA7YteSE4sYunQWcrjJujsptTpytDvBftIw8HZk4k=";
   };
 
   buildInputs = [ bashNonInteractive ];
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-25R8YQ115BvNiC8nmDpfDyiExeTXkfIDLmnw+yoXPuQ=";
+    hash = "sha256-Mf2qJrlNaLcqdQ06xdUMNK0C4MEuCSaz7W+6di3R9qQ=";
   };
 
   installPhase = ''
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
       makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-$name" --add-flags "$out/lib/bin/$name.js"
     done
 
+    ln -s "$out/bin/cdxgen-audit" "$out/bin/cdx-audit"
+
     runHook postInstall
   '';
 
