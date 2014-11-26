From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proot: allow static build
Date: Wed, 26 Nov 2014 18:47:41 +0000
Message-ID: <5142.patch.9bc82e0952c2@nixpkgs.nixlore.dev>
In-Reply-To: <5142@nixpkgs.nixlore.dev>
References: <5142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5142/commits/9bc82e0952c270c9ae0d4294a866ad25e38e2672
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/proot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index 3eaa85e41eaa..4faf8e561d86 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, talloc }:
+{ stdenv, fetchgit, talloc, enableStatic ? false }:
 
 stdenv.mkDerivation rec {
   name = "proot-${version}";
@@ -12,7 +12,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ talloc ];
 
-  preBuild = ''
+  preBuild = stdenv.lib.optionalString enableStatic ''
+    export LDFLAGS="-static -L${talloc}/lib"
+  '' + ''
     substituteInPlace GNUmakefile --replace "/usr/local" "$out"
   '';
 
