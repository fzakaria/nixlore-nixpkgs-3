From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: fix php plugin build
Date: Thu, 04 Jan 2018 13:31:06 +0000
Message-ID: <33420.patch.75926848e032@nixpkgs.nixlore.dev>
In-Reply-To: <33420@nixpkgs.nixlore.dev>
References: <33420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33420/commits/75926848e032d1ceff4f78994e8dd0144cac50e4
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 921708f2fd3f..1844282a21b0 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -5,6 +5,7 @@
 , systemd, withSystemd ? false
 , python2, python3, ncurses
 , ruby, php-embed
+, mysql
 }:
 
 let pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else "3"}" {
@@ -33,7 +34,7 @@ let pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else
                   (lib.nameValuePair "php" {
                     # usage: https://uwsgi-docs.readthedocs.io/en/latest/PHP.html#running-php-apps-with-nginx
                     path = "plugins/php";
-                    inputs = [ php-embed ] ++ php-embed.buildInputs;
+                    inputs = [ php-embed mysql.client ] ++ php-embed.buildInputs;
                   })
                 ];
 
