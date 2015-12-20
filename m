From: "Eduard-Mihai Burtescu" <edy.burt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert change from cp -v to cp -r in fira-code.
Date: Sun, 20 Dec 2015 20:26:30 +0000
Message-ID: <11848.patch.bcde1ffe77ac@nixpkgs.nixlore.dev>
In-Reply-To: <11848@nixpkgs.nixlore.dev>
References: <11848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11848/commits/bcde1ffe77ac9188b22419d06b53e884d7937b8c
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mistakenly used `-r` in #11842.
---
 pkgs/data/fonts/fira-code/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 02db24203b76..625794d9d3b7 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share/fonts/opentype
-    cp -r *.otf $out/share/fonts/opentype
+    cp -v *.otf $out/share/fonts/opentype
   '';
 
   meta = with stdenv.lib; {
