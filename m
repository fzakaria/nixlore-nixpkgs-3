From: "uwap" <me@uwap.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] quassel-webserver: add more types to module
Date: Wed, 19 Oct 2016 20:39:02 +0000
Message-ID: <19704.patch.ee70cfee3aa3@nixpkgs.nixlore.dev>
In-Reply-To: <19704@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704/commits/ee70cfee3aa39a8af0ef9fb195d391537403aa71
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/quassel-webserver.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
index d6d5ef1a4b37..e862f3043df1 100644
--- a/nixos/modules/services/web-apps/quassel-webserver.nix
+++ b/nixos/modules/services/web-apps/quassel-webserver.nix
@@ -31,7 +31,7 @@ in {
       };
       pkg = mkOption {
         default = pkgs.quassel-webserver;
-	description = "The quassel-webserver package";
+        description = "The quassel-webserver package";
       };
       quasselCoreHost = mkOption {
         default = "";
@@ -40,14 +40,17 @@ in {
       };
       quasselCorePort = mkOption {
         default = 4242;
+        type = types.int;
         description = "The default quassel core port";
       };
       initialBacklogLimit = mkOption {
         default = 20;
+        type = types.int;
         description = "Amount of backlogs to fetch per buffer on connection";
       };
       backlogLimit = mkOption {
         default = 100;
+        type = types.int;
         description = "Amount of backlogs to fetch per buffer after first retrieval";
       };
       secureCore = mkOption {
@@ -57,23 +60,28 @@ in {
       };
       theme = mkOption {
         default = "default";
+        type = types.str;
         description = "default or darksolarized";
       };
       prefixPath = mkOption {
         default = "";
+        type = types.str;
         description = "Configure this if you use a reverse proxy. Must start with a '/'";
         example = "/quassel";
       };
       port = mkOption {
         default = "60443";
+        type = types.int;
         description = "The port the quassel webserver should listen on";
       };
       useHttps = mkOption {
         default = true;
+        type = types.bool;
         description = "Whether the quassel webserver connection should be a https connection";
       };
       forceHostAndPort = mkOption {
         default = false;
+        type = types.bool;
         description = "Force the users to use the quasselCoreHost and quasselCorePort defaults";
       };
     };
