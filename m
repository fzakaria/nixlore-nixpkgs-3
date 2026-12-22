From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memcached: add updateScript
Date: Tue, 22 Dec 2026 01:06:36 +0000
Message-ID: <605791.patch.33ceca195e00@nixpkgs.nixlore.dev>
In-Reply-To: <605791@nixpkgs.nixlore.dev>
References: <605791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605791/commits/33ceca195e00e3abb1170f5c365fa8fa8ed303aa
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
