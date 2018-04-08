From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] Merge #37267: libvorbis, tremor: CVE-2018-5146 updates + SDL build impurity.
Date: Sun, 08 Apr 2018 01:05:12 +0000
Message-ID: <38586.patch.ca5ee61eaa33@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/ca5ee61eaa33d036fe75778b89e0ca0368ecc818
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65cf33571557af2574289f504176745512389717)
---
 pkgs/development/libraries/tremor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tremor/default.nix b/pkgs/development/libraries/tremor/default.nix
index 5609f1d67d17..6c6d144f9942 100644
--- a/pkgs/development/libraries/tremor/default.nix
+++ b/pkgs/development/libraries/tremor/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchgit, autoreconfHook, pkgconfig, libogg }:
 
 stdenv.mkDerivation rec {
-  name = "tremor-unstable-2018-03-16";
+  name = "tremor-git-${src.rev}";
 
   src = fetchgit {
     url = https://git.xiph.org/tremor.git;
