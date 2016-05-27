From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casperjs: do not move the current working directory
Date: Fri, 27 May 2016 11:56:25 +0000
Message-ID: <15750.patch.5c26160faef6@nixpkgs.nixlore.dev>
In-Reply-To: <15750@nixpkgs.nixlore.dev>
References: <15750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15750/commits/5c26160faef6a22d4dc13835022834acd88c7f94
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If /tmp and /nix are in different filesystems, this causes the `find`s
in the fixup phase to fail because of a stale file handle:

    find: cannot get current directory: No such file or directory
---
 pkgs/development/tools/casperjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/casperjs/default.nix b/pkgs/development/tools/casperjs/default.nix
index a4b9f23c5eb9..5b65f278f100 100644
--- a/pkgs/development/tools/casperjs/default.nix
+++ b/pkgs/development/tools/casperjs/default.nix
@@ -28,9 +28,9 @@ in stdenv.mkDerivation rec {
     make test
   '';
 
-
   installPhase = ''
-    mv $PWD $out
+    mkdir $out
+    find -maxdepth 1 ! -path . -exec mv {} $out \;
   '';
 
   meta = {
