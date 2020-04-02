From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/langtool: use DynamicUser
Date: Thu, 02 Apr 2020 15:15:04 +0000
Message-ID: <84115.patch.f429f4c417c0@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/f429f4c417c036db1afb5c9408ad75d750b387ee
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/languagetool.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index a97382c7fc9b..b4e1a0d9b152 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -50,8 +50,7 @@ in
       after = [ "network.target" ];
       description = "LanguageTool HTTP server";
       serviceConfig = {
-        User = "languagetool";
-        Group = "languagetool";
+        DynamicUser = true;
         Type = "simple";
         ExecStart = "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
         PrivateTmp = true;
@@ -64,10 +63,5 @@ in
         RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
       };
     };
-    users.users.languagetool = {
-      isSystemUser = true;
-      group = "languagetool";
-    };
-    users.groups.languagetool = { };
   };
 }
