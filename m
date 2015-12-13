From: "Yann Hodique" <hodiquey@vmware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zile: build on unix
Date: Sun, 13 Dec 2015 23:08:14 +0000
Message-ID: <11693.patch.38161e837237@nixpkgs.nixlore.dev>
In-Reply-To: <11693@nixpkgs.nixlore.dev>
References: <11693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11693/commits/38161e837237cb483d1081ebf53b942d1818173f
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zile works fine on non-linux unix systems
---
 pkgs/applications/editors/zile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
index 48839246600d..7282dc0ba202 100644
--- a/pkgs/applications/editors/zile/default.nix
+++ b/pkgs/applications/editors/zile/default.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation rec {
 
     maintainers = with maintainers; [ pSub ];
 
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
