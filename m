From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update 4.5.nix
Date: Thu, 08 Dec 2016 03:34:49 +0000
Message-ID: <20995.patch.3a6fed230936@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995/commits/3a6fed230936e4c637eb63c6737d3316ff357698
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/4.5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/4.5.nix b/pkgs/development/libraries/v8/4.5.nix
index 25e975043e76..812244baa6f3 100644
--- a/pkgs/development/libraries/v8/4.5.nix
+++ b/pkgs/development/libraries/v8/4.5.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  preBuild = stdenv.lib.optional (stdenv.lib.versionAtLeast version "4.3")
+  preBuild = stdenv.lib.optionalString (stdenv.lib.versionAtLeast version "4.3")
     ''
        make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES $makeFlags $buildFlags mksnapshot
        paxmark m out/Release/mksnapshot
