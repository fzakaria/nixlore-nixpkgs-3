From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] factorio: use `throw` instead of `abort`
Date: Sun, 10 Sep 2017 13:45:59 +0000
Message-ID: <29205.patch.f9ea527a0277@nixpkgs.nixlore.dev>
In-Reply-To: <29205@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205/commits/f9ea527a02773b33967bde2fe9675fb4d4d3c2e9
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise if you try to listing all available packages, you will get a
hard error on platforms not supported by this package.  Consequently the
tarball job was broken.
---
 pkgs/games/factorio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index e10d97a047b4..5ca699c33176 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -26,7 +26,7 @@ let
       demo     = bdist { };
     };
   };
-  actual = binDists.${stdenv.system}.${releaseType};
+  actual = binDists.${stdenv.system}.${releaseType} or throw "Factorio: unsupported platform";
 
   bdistForArch = arch: { sha256 ? null
                        , version ? "0.15.34"
@@ -34,7 +34,7 @@ let
                        , nameMut ? x: x
                        }:
     if sha256 == null then
-      abort "Factorio ${releaseType}-${arch.inTar} binaries are not (and were never?) available to download"
+      throw "Factorio ${releaseType}-${arch.inTar} binaries are not (and were never?) available to download"
     else {
       inherit version arch;
       src = fetcher {
