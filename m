From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] scx-loader: 1.1.3 -> 1.2.0
Date: Thu, 26 Nov 2026 14:40:32 +0000
Message-ID: <593662.patch.56a2d81f3e86@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/56a2d81f3e865e10c03db6a86baf27341a594900
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144032.vAmGgmR-lqLh80bG9hovBZMQzQ7z2D-Nu_4jjQenkfs@z>

---
 nixos/tests/scx-loader.nix             | 12 ++++++++++--
 pkgs/by-name/sc/scx-loader/package.nix |  6 +++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/scx-loader.nix b/nixos/tests/scx-loader.nix
index c158beb4628a..8038292f206d 100644
--- a/nixos/tests/scx-loader.nix
+++ b/nixos/tests/scx-loader.nix
@@ -16,6 +16,7 @@
       bpfland.configuration.services.scx-loader.config.default_sched = "scx_bpfland";
       cake.configuration.services.scx-loader.config.default_sched = "scx_cake";
       cosmos.configuration.services.scx-loader.config.default_sched = "scx_cosmos";
+      eevdf.configuration.services.scx-loader.config.default_sched = "scx_eevdf";
       flash.configuration.services.scx-loader.config.default_sched = "scx_flash";
       flow.configuration.services.scx-loader.config.default_sched = "scx_flow";
       forge.configuration.services.scx-loader.config.default_sched = "scx_forge";
@@ -23,8 +24,11 @@
       mlfq.configuration.services.scx-loader.config.default_sched = "scx_mlfq";
       p2dq.configuration.services.scx-loader.config.default_sched = "scx_p2dq";
       pandemonium.configuration.services.scx-loader.config.default_sched = "scx_pandemonium";
-      rustland.configuration.services.scx-loader.config.default_sched = "scx_rustland";
+      rburst.configuration.services.scx-loader.config.default_sched = "scx_rburst";
+      reevdf.configuration.services.scx-loader.config.default_sched = "scx_reevdf";
+      rlocal.configuration.services.scx-loader.config.default_sched = "scx_rlocal";
       rusty.configuration.services.scx-loader.config.default_sched = "scx_rusty";
+      rvtime.configuration.services.scx-loader.config.default_sched = "scx_rvtime";
       tickless.configuration.services.scx-loader.config.default_sched = "scx_tickless";
     };
   };
@@ -35,6 +39,7 @@
         "bpfland",
         "cake",
         "cosmos",
+        "eevdf",
         "flash",
         "flow",
         "forge",
@@ -42,8 +47,11 @@
         "mlfq",
         "p2dq",
         "pandemonium",
-        "rustland",
+        "rburst",
+        "reevdf",
+        "rlocal",
         "rusty",
+        "rvtime",
         "tickless",
     ]
 
diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
index 6c500a6a444d..18fc7a42b613 100644
--- a/pkgs/by-name/sc/scx-loader/package.nix
+++ b/pkgs/by-name/sc/scx-loader/package.nix
@@ -7,15 +7,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx-loader";
-  version = "1.1.3";
+  version = "1.2.0";
 
-  cargoHash = "sha256-N2bJBIqledSGxFmJQCBRIH6ZK0aGumGbL7kfrzgl7HI=";
+  cargoHash = "sha256-pRFbFOlJq/P7p6eJteQBEwuqYMreWbxW3bR0/rTBa5Y=";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx-loader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NbTakrEdk3pundjk554QrUpKTXxQl6I8Y/IgmxjGKuw=";
+    hash = "sha256-E0ktOABrxakMtC8rwO61Jq1M5agcEw21xqNDu3duNwc=";
   };
 
   __structuredAttrs = true;
