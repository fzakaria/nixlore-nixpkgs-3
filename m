From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-direnv: add preInstall/postInstall hooks
Date: Mon, 11 May 2020 07:42:45 +0000
Message-ID: <87584.patch.067e7ee24c28@nixpkgs.nixlore.dev>
In-Reply-To: <87584@nixpkgs.nixlore.dev>
References: <87584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87584/commits/067e7ee24c284ea5cf3e05c50bfaa9cca3222994
X-GitHub-Login: Mic92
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
