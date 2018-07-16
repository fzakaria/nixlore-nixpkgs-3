From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cryptominisat: set darwin's library environment variable as well
Date: Mon, 16 Jul 2018 01:39:22 +0000
Message-ID: <43594.patch.3e990b78b9f1@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/3e990b78b9f1e3c707e51a0da7378dcd0289fdaa
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 092e007f140f..1cde1f6ce15a 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   checkPhase = ''
-    LD_LIBRARY_PATH=$PWD/lib:$LD_LIBRARY_PATH make test
+    LD_LIBRARY_PATH=$PWD/lib:$LD_LIBRARY_PATH \
+    DYLD_LIBRARY_PATH=$PWD/lib:$DYLD_LIBRARY_PATH \
+      make test
   '';
 
   meta = with stdenv.lib; {
