From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: Make test parallelism follow enableParallelChecking & NIX_BUILD_CORES
Date: Wed, 30 Dec 2026 11:35:20 +0000
Message-ID: <609398.patch.fe480dc3f5d4@nixpkgs.nixlore.dev>
In-Reply-To: <609398@nixpkgs.nixlore.dev>
References: <609398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609398/commits/fe480dc3f5d4357f37f0af4f3aa93c1b899ab3b7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, the test runner was always running 8 tests in parallel. Caused some tests to time out on weak hardware with < 8 cores,
and builds with NIX_BUILD_CORES > 8 to not utilise all of the allocated CPU cores.
---
 pkgs/by-name/rs/rsync/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index bd87f5db1979..518d69c57a66 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -159,6 +159,17 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       )
     }
+  ''
+  # Test execution defaults to 8 cores
+  + ''
+    export CHECK_J=1
+    if [ "''${enableParallelChecking-1}" ]; then
+      export CHECK_J=$NIX_BUILD_CORES
+    fi
+
+    checkFlagsArray+=(
+      "CHECK_J=$CHECK_J"
+    )
   '';
 
   doCheck = true;
