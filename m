From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] glibc: replace with mcst.glibc when building for e2k
Date: Sat, 05 Dec 2026 09:45:04 +0000
Message-ID: <597868.patch.cc95ab36831b@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/cc95ab36831b3d1e71eb41a10c69493bff035b2f
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094504.CjjJJXWz-y0Oy8JZuJqRIIeriFgXwdw_B66DTBimAJ0@z>

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b990b5537667..c4fdb8334b2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5152,7 +5152,9 @@ with pkgs;
     withMinecraftPatch = true;
   };
 
-  glibc = callPackage ../development/libraries/glibc (
+  glibc = if stdenv.hostPlatform.isElbrus then
+    buildPackages.mcst.glibc
+  else callPackage ../development/libraries/glibc (
     if stdenv.hostPlatform != stdenv.buildPlatform then
       {
         stdenv = gccCrossLibcStdenv; # doesn't compile without gcc
