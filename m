From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpfpm module: Make extraConfig and poolConfigs mergeable by switching option type to types.lines
Date: Tue, 11 Mar 2014 23:07:24 +0000
Message-ID: <1924.patch.4e2357313811@nixpkgs.nixlore.dev>
In-Reply-To: <1924@nixpkgs.nixlore.dev>
References: <1924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1924/commits/4e2357313811f486a5c61aafeab5718e3c04f24b
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm.nix b/nixos/modules/services/web-servers/phpfpm.nix
index 9be8390fb6ab..76ec41244627 100644
--- a/nixos/modules/services/web-servers/phpfpm.nix
+++ b/nixos/modules/services/web-servers/phpfpm.nix
@@ -24,7 +24,7 @@ in {
   options = {
     services.phpfpm = {
       extraConfig = mkOption {
-        type = types.str;
+        type = types.lines;
         default = "";
         description = ''
           Extra configuration that should be put in the global section of
@@ -36,7 +36,7 @@ in {
       };
 
       poolConfigs = mkOption {
-        type = types.attrsOf types.str;
+        type = types.attrsOf types.lines;
         default = {};
         example = {
           mypool = ''
