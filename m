From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ExecStart instead of script wrapper, %n for container name
Date: Mon, 04 Feb 2019 08:41:52 +0000
Message-ID: <55179.patch.33c1e31da285@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179/commits/33c1e31da285f0bc7d8b9d521b97b627f6dfc465
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/docker-containers.nix      | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 63cf1f0656fd..98b68efb29d2 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -96,15 +96,15 @@ let
       };
     };
 
-  mkService = name: container:
-    let containerName = "nixos-${name}"; in {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "docker.service" "docker.socket" ];
-      requires = [ "docker.service" "docker.socket" ];
-      script = concatStringsSep " \\\n  " ([
-        "exec ${pkgs.docker}/bin/docker run"
+  mkService = name: container: {
+    wantedBy = [ "multi-user.target" ];
+    after = [ "docker.service" "docker.socket" ];
+    requires = [ "docker.service" "docker.socket" ];
+    serviceConfig = {
+      ExecStart = concatStringsSep " \\\n  " ([
+        "${pkgs.docker}/bin/docker run"
         "--rm"
-        "--name=${containerName}"
+        "--name=%n"
         "--log-driver=${container.log-driver}"
       ] ++ optional (! isNull container.entrypoint)
         "--entrypoint=${escapeShellArg container.entrypoint}"
@@ -113,21 +113,19 @@ let
         ++ optional (! isNull container.user) "-u ${escapeShellArg container.user}"
         ++ (map (v: "-v ${escapeShellArg v}") container.volumes)
         ++ optional (! isNull container.workdir) "-w ${escapeShellArg container.workdir}"
-        # I know escapeShellArgs exists; this results in prettier output
         ++ map escapeShellArg container.extraDockerOptions
         ++ [container.image]
+        ++ map escapeShellArg container.cmd
       );
-      scriptArgs = escapeShellArgs container.cmd;
-      preStop = "${pkgs.docker}/bin/docker stop ${containerName}";
-      reload = "${pkgs.docker}/bin/docker restart ${containerName}";
-      serviceConfig = {
-        ExecStartPre = "-${pkgs.docker}/bin/docker rm -f ${containerName}";
-        ExecStopPost = "-${pkgs.docker}/bin/docker rm -f ${containerName}";
-        TimeoutStartSec = 0;
-        TimeoutStopSec = 120;
-        Restart = "always";
-      };
+      ExecStartPre = "-${pkgs.docker}/bin/docker rm -f %n";
+      ExecStop = "${pkgs.docker}/bin/docker stop %n";
+      ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
+      ExecReload = "${pkgs.docker}/bin/docker restart %n";
+      TimeoutStartSec = 0;
+      TimeoutStopSec = 120;
+      Restart = "always";
     };
+  };
 
 in {
 
