From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cryptominisat: more verbose
Date: Mon, 16 Jul 2018 01:39:27 +0000
Message-ID: <43594.patch.8851641f7fd5@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/8851641f7fd5077beb7b82c7e972048b20927fe1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index fdd4598df7ad..c6e7e38a7c23 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     LD_LIBRARY_PATH=$PWD/lib:$LD_LIBRARY_PATH \
     DYLD_LIBRARY_PATH=$PWD/lib:$DYLD_LIBRARY_PATH \
-      make test
+      make test ARGS=-VV
   '';
 
   meta = with stdenv.lib; {
