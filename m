From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] prefetch-npm-deps: add updateScript
Date: Sun, 27 Dec 2026 09:17:04 +0000
Message-ID: <607971.patch.456ec8686fd9@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/456ec8686fd95130e7c6448052a7c01867d32122
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091704.bIt28zTv1666VOcgGiMYW_6p6ggsv8_3R_r1zuIShS8@z>

---
 pkgs/build-support/node/prefetch-npm-deps/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index ff0b4e73bd03..0adcb33e86c7 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -13,12 +13,13 @@
   prefetch-npm-deps,
   fetchNpmDeps,
   config,
+  inTreeCargoUpdater,
 }:
 
 {
   prefetch-npm-deps = rustPlatform.buildRustPackage {
     pname = "prefetch-npm-deps";
-    version = (lib.importTOML ./Cargo.toml).package.version;
+    version = "0.1.0";
 
     __structuredAttrs = true;
 
@@ -49,6 +50,11 @@
       }
     '';
 
+    passthru.updateScript = inTreeCargoUpdater {
+      crateDir = ./.;
+      packageFile = ./default.nix;
+    };
+
     passthru.tests =
       let
         makeTestSrc =
