From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ipfs: patch shebang in builder script
Date: Tue, 28 Apr 2020 18:44:20 +0000
Message-ID: <86242.patch.e89ceffefbcb@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242/commits/e89ceffefbcbe36f6797e783053cbc4dcb092f62
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ipfs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
index 037b94f9acf7..f8b229d21ac0 100644
--- a/pkgs/applications/networking/ipfs/default.nix
+++ b/pkgs/applications/networking/ipfs/default.nix
@@ -5,11 +5,6 @@ buildGoModule rec {
   version = "0.5.0";
   rev = "v${version}";
 
-  buildPhase = ''
-    sed -i 'd#\$(d)/preload.sh > $@#' plugin/loader/Rules.mk
-    make install
-  '';
-
   src = fetchFromGitHub {
     owner = "ipfs";
     repo = "go-ipfs";
@@ -19,6 +14,11 @@ buildGoModule rec {
 
   postPatch = ''
     rm -rf test/dependencies
+    patchShebangs plugin/loader/preload.sh
+  '';
+
+  buildPhase = ''
+    make install
   '';
 
   modSha256 = "00xgsvpl47miy6paxl8yn6p76h6ssccackh50z0l4r5s7wcc25q8";
