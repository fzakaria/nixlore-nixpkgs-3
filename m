From: "Philipp Jungkamp" <philipp@jungkamp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kakoune: Use correct makeFlags for cross compilation
Date: Thu, 17 Dec 2026 18:57:56 +0000
Message-ID: <603884.patch.282da9a32659@nixpkgs.nixlore.dev>
In-Reply-To: <603884@nixpkgs.nixlore.dev>
References: <603884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603884/commits/282da9a32659a348a43a0e08d27c59b1b6382451
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index 39ddff428362..c261ec8c3a6d 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "debug=no"
+    "os=${stdenv.hostPlatform.uname.system}"
+    "CXX=${stdenv.cc.targetPrefix}c++"
     "PREFIX=${placeholder "out"}"
   ];
 
@@ -24,9 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   enableParallelBuilding = true;
-  preBuild = ''
-    appendToVar makeFlags "CXX=$CXX"
-  '';
 
   doInstallCheck = true;
   installCheckPhase = ''
