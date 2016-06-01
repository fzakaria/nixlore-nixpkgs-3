From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] seafile: run seahub-fcgi on private address
Date: Wed, 01 Jun 2016 15:07:01 +0000
Message-ID: <15900.patch.e1f6650032bc@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/e1f6650032bc5f31d8a6e7b3362ba5c9348d6c37
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is meant to be run behind an nginx proxy.
---
 nixos/modules/services/networking/seafile.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index 128dc09b6cff..f503a370cbb6 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -188,7 +188,7 @@ in {
         Group = "seafile";
         RuntimeDirectory = "seafile";
         WorkingDirectory = pkgs.seafile-seahub;
-        ExecStart = "${pkgs.seafile-seahub}/manage.py runfcgi host=0.0.0.0 port=8000 pidfile=${runDir}/seahub.pid outlog=${logDir}/seahub_access.log errlog=${logDir}/seahub_error.log";
+        ExecStart = "${pkgs.seafile-seahub}/manage.py runfcgi host=127.0.0.1 port=8000 pidfile=${runDir}/seahub.pid outlog=${logDir}/seahub_access.log errlog=${logDir}/seahub_error.log";
         PIDFile = "${runDir}/seahub.pid";
       };
       preStart = ''
