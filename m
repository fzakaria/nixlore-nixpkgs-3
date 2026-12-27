From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gforth:_0.7.9=5F20260729_=E2=86=92_1.0.2?=
Date: Sun, 27 Dec 2026 06:45:30 +0000
Message-ID: <607937.patch.c807e0e35db1@nixpkgs.nixlore.dev>
In-Reply-To: <607937@nixpkgs.nixlore.dev>
References: <607937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607937/commits/c807e0e35db154d547454eb7644cbf76d7d6e821
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix                    | 4 ++--
 pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 925e0b94dcb1..e38f9e0d0907 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gforth";
-  version = "0.7.9_20260729";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
     rev = finalAttrs.version;
-    hash = "sha256-yI1cXsz5k5Uv1mEI9zXNkmag2EOUDJgeuYzwD8Ht6p8=";
+    hash = "sha256-Dw/Jk4XcByzZ+t9v3hNjJubAS8PnNXEwA8lqEn9E4X4=";
   };
 
   patches = [ ./use-nproc-instead-of-fhs.patch ];
diff --git a/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch b/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
index b4dec2626a54..3ba8a215d77a 100644
--- a/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
+++ b/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
@@ -6,7 +6,7 @@ index 9c675d06..df858f3d 100644
      s>number drop
      r> free throw
  [ELSE] e? os-type s" linux" search nip nip [IF]
--	s" /sys/devices/system/cpu/present" slurp-file over >r
+-	s" /sys/devices/system/cpu/online" slurp-file over >r
 -	#lf -scan '-' $split 2nip
 -	s>number drop 1+
 +	s" nproc" r/o open-pipe throw slurp-fid over >r
