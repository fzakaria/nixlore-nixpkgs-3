From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsh-command-time: nitpicks
Date: Sun, 26 Nov 2017 20:40:34 +0000
Message-ID: <32083.patch.ed2d7c089ab0@nixpkgs.nixlore.dev>
In-Reply-To: <32083@nixpkgs.nixlore.dev>
References: <32083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32083/commits/ed2d7c089ab0afaf9fcfd62d1922dac1e625197b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh-command-time/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/shells/zsh-command-time/default.nix b/pkgs/shells/zsh-command-time/default.nix
index ccf0aa685875..453a57744071 100644
--- a/pkgs/shells/zsh-command-time/default.nix
+++ b/pkgs/shells/zsh-command-time/default.nix
@@ -18,18 +18,14 @@ stdenv.mkDerivation rec {
     sha256 = "0hr9c7196wy9cg7vkmknszr2h446yvg9pqrq0rf3213kz074dhpg";
   };
 
-  phases = "installPhase";
-
   installPhase = ''
     install -D $src/command-time.plugin.zsh --target-directory=$out/share/zsh-command-time
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Plugin that output time: xx after long commands";
     homepage = https://github.com/popstas/zsh-command-time;
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.mit;
+    platforms = platforms.unix;
   };
 }
-
-
