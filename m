From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-direnv: add preInstall/postInstall hooks
Date: Sun, 10 May 2020 09:22:48 +0000
Message-ID: <87475.patch.9d405dd37024@nixpkgs.nixlore.dev>
In-Reply-To: <87475@nixpkgs.nixlore.dev>
References: <87475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87475/commits/9d405dd370246059cf774c2af86438c2e6324240
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-direnv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index 2d1337955009..299550aa0cbf 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
