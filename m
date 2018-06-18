From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] connect: works on darwin
Date: Mon, 18 Jun 2018 17:39:02 +0000
Message-ID: <42172.patch.a6e28b076e74@nixpkgs.nixlore.dev>
In-Reply-To: <42172@nixpkgs.nixlore.dev>
References: <42172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42172/commits/a6e28b076e74be57c17a0de200ff4cbb429a6b7d
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/connect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/connect/default.nix b/pkgs/tools/networking/connect/default.nix
index f7a0c00fb481..3d63340adb0b 100644
--- a/pkgs/tools/networking/connect/default.nix
+++ b/pkgs/tools/networking/connect/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       '';
     homepage = https://bitbucket.org/gotoh/connect/wiki/Home;
     license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
 }
