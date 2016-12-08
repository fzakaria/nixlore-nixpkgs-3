From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update default.nix
Date: Thu, 08 Dec 2016 03:34:50 +0000
Message-ID: <20995.patch.8c03acedb222@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995/commits/8c03acedb2221e3c00812bd3b82272ce8940370e
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index de8dfb53bd56..c2ea3e471609 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
   
-  preBuild = stdenv.lib.optional (stdenv.lib.versionAtLeast version "4.3")
+  preBuild = stdenv.lib.optionalString (stdenv.lib.versionAtLeast version "4.3")
     ''
        make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES $makeFlags $buildFlags mksnapshot
        paxmark m out/Release/mksnapshot
