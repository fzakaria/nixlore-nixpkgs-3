From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memcached: add updateScript
Date: Tue, 22 Dec 2026 01:06:26 +0000
Message-ID: <605789.patch.4e98ae60801d@nixpkgs.nixlore.dev>
In-Reply-To: <605789@nixpkgs.nixlore.dev>
References: <605789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605789/commits/4e98ae60801de72c80d7e9fae428cf65a7844a46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 3283ae516bee14dbb809084843b6de3f2ef04b8d)
---
 pkgs/by-name/me/memcached/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index d724a47ef786..eed81cf9b57b 100644
--- a/pkgs/by-name/me/memcached/package.nix
+++ b/pkgs/by-name/me/memcached/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   cyrus_sasl,
   libevent,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -40,7 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "memcached";
   };
-  passthru.tests = {
-    smoke-tests = nixosTests.memcached;
+  passthru = {
+    tests = {
+      smoke-tests = nixosTests.memcached;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--url=https://github.com/memcached/memcached" ];
+    };
   };
 })
