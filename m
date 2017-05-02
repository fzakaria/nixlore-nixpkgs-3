From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] barony: include editor
Date: Tue, 02 May 2017 10:38:27 +0000
Message-ID: <25432.patch.4408b9060940@nixpkgs.nixlore.dev>
In-Reply-To: <25432@nixpkgs.nixlore.dev>
References: <25432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25432/commits/4408b90609407544dd8b32de0e2a754ac0db51de
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/barony/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/barony/default.nix b/pkgs/games/barony/default.nix
index d28ffa5b3471..deb1b88fb353 100644
--- a/pkgs/games/barony/default.nix
+++ b/pkgs/games/barony/default.nix
@@ -21,11 +21,10 @@ stdenv.mkDerivation {
 
   cmakeFlags = [ "-DFMOD_ENABLED=OFF" "-DOPENAL_ENABLED=ON" ];
 
-  buildPhase = "make barony";
-
   installPhase = ''
     mkdir -p $out/bin
     cp barony $out/bin
+    cp editor $out/bin/barony-editor
   '';
 
   patches = [
