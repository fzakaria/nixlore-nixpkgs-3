From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotop: works on non-Linux Unixes
Date: Mon, 23 Jul 2018 11:46:48 +0000
Message-ID: <44006.patch.20070b4ba0d8@nixpkgs.nixlore.dev>
In-Reply-To: <44006@nixpkgs.nixlore.dev>
References: <44006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44006/commits/20070b4ba0d87ac1f1439ef662d7d64ef6f755a9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the README:

> Working and tested on Linux and OSX, with Windows support being worked
> on.
---
 pkgs/tools/system/gotop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index 2244f5c90d37..0afdb28728c8 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -18,6 +18,6 @@ buildGoPackage rec {
     homepage = https://github.com/cjbassi/gotop;
     license = licenses.agpl3;
     maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
