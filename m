From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] memcached: add updateScript
Date: Sun, 27 Dec 2026 00:45:03 +0000
Message-ID: <607833.patch.3283ae516bee@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/3283ae516bee14dbb809084843b6de3f2ef04b8d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/me/memcached/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index a9d895dc01cc..205d792eee46 100644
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
