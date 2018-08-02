From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tomcat: correct type specification for virtualHosts
Date: Thu, 02 Aug 2018 15:50:32 +0000
Message-ID: <44365.patch.7fb40c6503fb@nixpkgs.nixlore.dev>
In-Reply-To: <44365@nixpkgs.nixlore.dev>
References: <44365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44365/commits/7fb40c6503fb9dc3fd1042d2883ab20bf7e2c808
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrong specification was introduced as part of commit 472f16d.

Fixes #44361.
---
 nixos/modules/services/web-servers/tomcat.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index d8ccb7ca65d6..3a552f7a7502 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -118,8 +118,15 @@ in
         type = types.listOf (types.submodule {
           options = {
             name = mkOption {
-              type = types.listOf types.str;
+              type = types.str;
               description = "name of the virtualhost";
+            };
+            webapps = mkOption {
+              type = types.listOf types.path;
+              description = ''
+                List containing web application WAR files and/or directories containing
+                web applications and configuration files for the virtual host.
+              '';
               default = [];
             };
           };
