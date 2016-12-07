From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gti: 2015-05-21 -> 2016-12-07
Date: Wed, 07 Dec 2016 15:03:46 +0000
Message-ID: <20974.patch.e4d4a33c0f42@nixpkgs.nixlore.dev>
In-Reply-To: <20974@nixpkgs.nixlore.dev>
References: <20974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20974/commits/e4d4a33c0f425c07be6ea520a66c04ea5cfa3993
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to replace gcc with cc thanks to
https://github.com/rwos/gti/pull/26
---
 pkgs/tools/misc/gti/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/gti/default.nix b/pkgs/tools/misc/gti/default.nix
index 3705dd832e9d..726c7a115eef 100644
--- a/pkgs/tools/misc/gti/default.nix
+++ b/pkgs/tools/misc/gti/default.nix
@@ -2,19 +2,15 @@
 
 stdenv.mkDerivation rec {
   name = "gti-${version}";
-  version = "2015-05-21";
+  version = "2016-12-07";
 
   src = fetchFromGitHub {
     owner = "rwos";
     repo = "gti";
-    rev = "edaac795b0b0ff01f2347789f96c740c764bf376";
-    sha256 = "1wki7d61kcmv9s3xayky9cz84qa773x3y1z88y768hq8ifwadcbn";
+    rev = "d78001bd5b4b6f6ad853b4ec810e9a1ecde1ee32";
+    sha256 = "0449h9m16x542fy6gmhqqkvkg7z7brxw5vmb85nkk1gdlr9pl1mr";
   };
 
-  prePatch = ''
-    substituteInPlace Makefile --replace gcc cc
-  '';
-
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man6
     cp gti $out/bin
