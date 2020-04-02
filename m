From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/langtool: rename user lanftool -.> languagetool
Date: Thu, 02 Apr 2020 15:15:02 +0000
Message-ID: <84115.patch.212247bd226e@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/212247bd226e1238a8158f4d5afceed8ca1e48ea
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/languagetool.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index f27d2dd4a872..25ea4d154584 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -50,8 +50,8 @@ in
       after = [ "network.target" ];
       description = "LanguageTool HTTP server";
       serviceConfig = {
-        User = "langtool";
-        Group = "langtool";
+        User = "languagetool";
+        Group = "languagetool";
         Type = "simple";
         ExecStart = "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
         PrivateTmp = true;
@@ -64,10 +64,10 @@ in
         RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
       };
     };
-    users.users.langtool = {
+    users.users.languagetool = {
       isSystemUser = true;
-      group = "langtool";
+      group = "languagetool";
     };
-    users.groups.langtool = { };
+    users.groups.languagetool = { };
   };
 }
