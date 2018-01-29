From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Compile kernel with gcc7 to enable redpoline.
Date: Mon, 29 Jan 2018 13:50:59 +0000
Message-ID: <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
In-Reply-To: <34385@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385/commits/f1ffaf589989c68d742d0beecf7b0cfb15ca56df
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c780c0b7b6f3..8a23981218de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13159,7 +13159,10 @@ with pkgs;
 
   # A function to build a manually-configured kernel
   linuxManualConfig = pkgs.buildLinux;
-  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
+  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {
+    # Build kernel with gcc 7.3.0 (or later) to have a retpoline enabled compiler.
+    buildPackages = buildPackages // { stdenv = overrideCC buildPackages.stdenv gcc7; };
+  });
 
   keyutils = callPackage ../os-specific/linux/keyutils { };
 
