From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: fix x-compilation for out-of-tree kernel modules
Date: Sun, 28 Jul 2019 23:28:37 +0000
Message-ID: <65535.patch.584a21298293@nixpkgs.nixlore.dev>
In-Reply-To: <65535@nixpkgs.nixlore.dev>
References: <65535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65535/commits/584a2129829326e08214c8bfd34a410c813218d1
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6903fc15ef11..88d00ba71339 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15843,6 +15843,7 @@ in
 
   aggregateModules = modules:
     callPackage ../os-specific/linux/kmod/aggregator.nix {
+      inherit (buildPackages) kmod;
       inherit modules;
     };
 
