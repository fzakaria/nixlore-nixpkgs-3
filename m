From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linuxPackages_4_18.openafs_1_8: broken
Date: Mon, 20 Aug 2018 22:38:38 +0000
Message-ID: <45410.patch.358ca401da42@nixpkgs.nixlore.dev>
In-Reply-To: <45410@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410/commits/358ca401da42c95b1c8c315c3b6d3d842bb4b9ec
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/1.8/module.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index 356d3cf37c3b..8eeac8696c02 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -54,7 +54,9 @@ in stdenv.mkDerivation rec {
     license = licenses.ipl10;
     platforms = platforms.linux;
     maintainers = [ maintainers.z77z maintainers.spacefrogg ];
-    broken = (versionOlder kernel.version "3.18") || stdenv.targetPlatform.isAarch64;
+    broken = (versionOlder kernel.version "3.18") ||
+             (versionAtLeast kernel.version "4.18") ||
+             stdenv.targetPlatform.isAarch64;
   };
 
 }
