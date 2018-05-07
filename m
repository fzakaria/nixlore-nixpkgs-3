From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bluemix: restrict to x86_64-linux
Date: Mon, 07 May 2018 22:09:29 +0000
Message-ID: <40147.patch.a1fd3fd24937@nixpkgs.nixlore.dev>
In-Reply-To: <40147@nixpkgs.nixlore.dev>
References: <40147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40147/commits/a1fd3fd2493748dd7f911ac9bf6c2b22565112ea
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/bluemix-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/bluemix-cli/default.nix b/pkgs/tools/admin/bluemix-cli/default.nix
index 058b8b60a4b1..f014d09b5c72 100644
--- a/pkgs/tools/admin/bluemix-cli/default.nix
+++ b/pkgs/tools/admin/bluemix-cli/default.nix
@@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://console.bluemix.net/docs/cli/reference/bluemix_cli/download_cli.html#download_install";
     license      = licenses.unfree;
     maintainers  = maintainers.tazjin;
-    platforms    = platforms.linux;
+    platforms    = [ "x86_64-linux" ];
   };
 }
