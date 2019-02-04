From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] PR feedback: better description and example formatting
Date: Mon, 04 Feb 2019 08:41:53 +0000
Message-ID: <55179.patch.12cda8699fe8@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/12cda8699fe858447fbea500604e3d94c0cf94f5
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/docker-containers.nix      | 65 ++++++++++++++-----
 1 file changed, 47 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 98b68efb29d2..3e3a1cdab3f3 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -19,32 +19,44 @@ let
           type =  with types; listOf str;
           default = [];
           description = "Commandline arguments to pass to the image's entrypoint.";
+          literalExample = ''
+            ["--port=9000"]
+          '';
         };
 
         entrypoint = mkOption {
           type = with types; nullOr str;
           description = "Overwrite the default entrypoint of the image.";
           default = null;
+          example = "/bin/my-app";
         };
 
         environment = mkOption {
           type = with types; attrsOf str;
           default = {};
           description = "Environment variables to set for this container.";
-          example = {
-            DATABASE_HOST = "db.example.com";
-            DATABASE_PORT = "3306";
-          };
+          literalExample = ''
+            {
+              DATABASE_HOST = "db.example.com";
+              DATABASE_PORT = "3306";
+            }
+        '';
         };
 
         log-driver = mkOption {
           type = types.str;
           default = "none";
           description = ''
-            Logging driver for the container.  The default of "none" means that
-            the container's logs will be handled as part of the systemd unit.
-            Setting this to "journald" will result in duplicate logging, but
-            the container's logs will be visible to the `docker logs` command.
+            Logging driver for the container.  The default of
+            <literal>"none"</literal> means that the container's logs will be
+            handled as part of the systemd unit.  Setting this to
+            <literal>"journald"</literal> will result in duplicate logging, but
+            the container's logs will be visible to the <command>docker
+            logs</command> command.
+
+            For more details and a full list of logging drivers, refer to the
+            <a href="https://docs.docker.com/engine/reference/run/#logging-drivers---log-driver">
+            Docker engine documentation</a>
           '';
         };
 
@@ -52,9 +64,12 @@ let
           type = with types; attrsOf str;
           default = {};
           description = "Network ports to forward from the host to this container.";
-          example = {
-            "8080" = "9000/tcp";
-          };
+          literalExample = ''
+            {
+              # "port_on_host" = "port_in_container"
+              "8080" = "9000/tcp";
+            }
+          '';
         };
 
         user = mkOption {
@@ -73,11 +88,23 @@ let
           # mount options.
           type = with types; listOf str;
           default = [];
-          description = "List of volumes to attach to this container.";
-          example = [
-            "volume_name:/path/inside/container"
-            "/path/on/host:/path/inside/container"
-          ];
+          description = ''
+            List of volumes to attach to this container.
+
+            Note that this is a list of <literal>"src:dst"</literal> strings to
+            allow for <literal>src</literal> to refer to
+            <literal>/nix/store</literal> paths, which would difficult with an
+            attribute set.  There are also a variety of mount options available
+            as a third field; please refer to the
+            <a href="https://docs.docker.com/engine/reference/run/#volume-shared-filesystems">
+            docker engine documentation</a> for details.
+          '';
+          literalExample = ''
+            [
+              "volume_name:/path/inside/container"
+              "/path/on/host:/path/inside/container"
+            ]
+          '';
         };
 
         workdir = mkOption {
@@ -90,8 +117,10 @@ let
         extraDockerOptions = mkOption {
           type = with types; listOf str;
           default = [];
-          description = "Extra options for `docker run`.";
-          example = ["--network=host"];
+          description = "Extra options for <command>docker run</command>.";
+          literalExample = ''
+            ["--network=host"]
+          '';
         };
       };
     };
