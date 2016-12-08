From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update default.nix
Date: Thu, 08 Dec 2016 03:34:48 +0000
Message-ID: <20995.patch.77918848c0ae@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995/commits/77918848c0ae85bdd82207a8b053b0ca8f4bdcbb
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index c8e9d4affa85..de8dfb53bd56 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
   
-  preBuild = stdenv.lib.optional ((builtins.compareVersions version "4.3") >= 0) 
+  preBuild = stdenv.lib.optional (stdenv.lib.versionAtLeast version "4.3")
     ''
        make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES $makeFlags $buildFlags mksnapshot
        paxmark m out/Release/mksnapshot
