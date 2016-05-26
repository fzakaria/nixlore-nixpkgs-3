From: "Chris Jefferson" <caj21@st-andrews.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p7zip: Fix darwin build
Date: Thu, 26 May 2016 09:06:35 +0000
Message-ID: <15715.patch.ac2625e3b147@nixpkgs.nixlore.dev>
In-Reply-To: <15715@nixpkgs.nixlore.dev>
References: <15715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15715/commits/ac2625e3b1476cac5b50decc29d901d1310d1b0d
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/p7zip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
index a0f3bcb0ebb9..63487b460343 100644
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ b/pkgs/tools/archivers/p7zip/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     makeFlagsArray=(DEST_HOME=$out)
     buildFlags=all3
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
-    cp makefile.macosx_64bits makefile.machine
+    cp makefile.macosx_llvm_64bits makefile.machine
   '';
 
   enableParallelBuilding = true;
