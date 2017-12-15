From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build of opensubdiv
Date: Fri, 15 Dec 2017 09:41:29 +0000
Message-ID: <32705.patch.2679ae3d9a1b@nixpkgs.nixlore.dev>
In-Reply-To: <32705@nixpkgs.nixlore.dev>
References: <32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32705/commits/2679ae3d9a1b59e85a3bb64d4390d511657435db
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #31426
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7fd2295b166..9469154ae34b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10239,7 +10239,6 @@ with pkgs;
 
   opensubdiv = callPackage ../development/libraries/opensubdiv {
     cudaSupport = config.cudaSupport or false;
-    cmake = cmake_2_8;
   };
 
   open-wbo = callPackage ../applications/science/logic/open-wbo {};
