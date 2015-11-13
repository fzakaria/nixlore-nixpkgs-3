From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/64] Fixing the evaluation broken at 8a18bc8722dc1739b5b2109d556
Date: Fri, 13 Nov 2015 03:12:03 +0000
Message-ID: <11001.patch.9fc54f9aa52f@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001/commits/9fc54f9aa52ff344b0c8e2f5a348d0b01d387a45
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

niksnut pointed this out in
https://github.com/NixOS/nixpkgs/commit/8a18bc8722dc1739b5b2109d556032ca9a068bbd#commitcomment-14498732
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b206ad644c0..394de03d6715 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11694,7 +11694,7 @@ let
   fomp = callPackage ../applications/audio/fomp { };
 
   freecad = callPackage ../applications/graphics/freecad {
-    boost = boost156;
+    boost = boost155;
     opencascade = opencascade_oce;
     inherit (pythonPackages) matplotlib pycollada;
   };
