From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] zathura: No need for manual rst2man path anymore
Date: Tue, 27 Feb 2018 15:38:28 +0000
Message-ID: <35880.patch.f0760368155a@nixpkgs.nixlore.dev>
In-Reply-To: <35880@nixpkgs.nixlore.dev>
References: <35880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35880/commits/f0760368155a564582dfc7c96b65d7357a3f24db
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4271a210b0ac9fbbea5382ddee1cfa835f3e35b9)
---
 pkgs/applications/misc/zathura/core/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 2e0f22f3e522..877ea4b28dde 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=$(out)"
-    "RSTTOMAN=${docutils}/bin/rst2man.py"
     "VERBOSE=1"
     "TPUT=${ncurses.out}/bin/tput"
     (optionalString synctexSupport "WITH_SYNCTEX=1")
