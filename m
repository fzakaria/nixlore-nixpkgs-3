From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Fix docbook formatting (oops)
Date: Mon, 04 Feb 2019 08:41:54 +0000
Message-ID: <55179.patch.2bdaa5e02023@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/2bdaa5e02023e6239cd3923f7f88463a5d9ce01f
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/docker-containers.nix      | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 3e3a1cdab3f3..aca379eb2cf7 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -19,7 +19,7 @@ let
           type =  with types; listOf str;
           default = [];
           description = "Commandline arguments to pass to the image's entrypoint.";
-          literalExample = ''
+          example = literalExample ''
             ["--port=9000"]
           '';
         };
@@ -35,7 +35,7 @@ let
           type = with types; attrsOf str;
           default = {};
           description = "Environment variables to set for this container.";
-          literalExample = ''
+          example = literalExample ''
             {
               DATABASE_HOST = "db.example.com";
               DATABASE_PORT = "3306";
@@ -55,8 +55,8 @@ let
             logs</command> command.
 
             For more details and a full list of logging drivers, refer to the
-            <a href="https://docs.docker.com/engine/reference/run/#logging-drivers---log-driver">
-            Docker engine documentation</a>
+            <link xlink:href="https://docs.docker.com/engine/reference/run/#logging-drivers---log-driver">
+            Docker engine documentation</link>
           '';
         };
 
@@ -64,7 +64,7 @@ let
           type = with types; attrsOf str;
           default = {};
           description = "Network ports to forward from the host to this container.";
-          literalExample = ''
+          example = literalExample ''
             {
               # "port_on_host" = "port_in_container"
               "8080" = "9000/tcp";
@@ -83,9 +83,6 @@ let
         };
 
         volumes = mkOption {
-          # Note: these are "src:dst" lists so it's possible for `src`
-          # to refer to a /nix/store path, and for `dst` to include
-          # mount options.
           type = with types; listOf str;
           default = [];
           description = ''
@@ -96,10 +93,10 @@ let
             <literal>/nix/store</literal> paths, which would difficult with an
             attribute set.  There are also a variety of mount options available
             as a third field; please refer to the
-            <a href="https://docs.docker.com/engine/reference/run/#volume-shared-filesystems">
-            docker engine documentation</a> for details.
+            <link xlink:href="https://docs.docker.com/engine/reference/run/#volume-shared-filesystems">
+            docker engine documentation</link> for details.
           '';
-          literalExample = ''
+          example = literalExample ''
             [
               "volume_name:/path/inside/container"
               "/path/on/host:/path/inside/container"
@@ -118,7 +115,7 @@ let
           type = with types; listOf str;
           default = [];
           description = "Extra options for <command>docker run</command>.";
-          literalExample = ''
+          example = literalExample ''
             ["--network=host"]
           '';
         };
