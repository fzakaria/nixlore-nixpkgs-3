From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] docker-containers: split container creation / run stages
Date: Sun, 16 Jun 2019 20:32:46 +0000
Message-ID: <63241.patch.8747bf9eafa8@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/8747bf9eafa85fb94b27e1cda415b3bed7011b34
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By doing this, we have systemd only supervise the actual run of the container, not the creation of it.
This may seem slightly silly, but if we ever wanted to add support for extra commands before / after container launch (like extra networks), this makes it super straightforward.
Plus, the idea of having the actual supervised start command be the one that _launches_ the container feels better?
---
 .../virtualisation/docker-containers.nix      | 51 ++++++++++---------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 3ae76eaa61f2..b2d27aca5814 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -223,30 +223,35 @@ let
     after = [ "docker.service" "docker.socket" ];
     requires = [ "docker.service" "docker.socket" ];
     serviceConfig = {
-      ExecStart = concatStringsSep " \\\n  " ([
-        "${pkgs.docker}/bin/docker run"
-        "--rm"
-        "--name=%n"
-        "--log-driver=${container.log-driver}"
-        "--network=${container.network}"
-      ] ++ optional (container.entrypoint != null)
-        "--entrypoint=${escapeShellArg container.entrypoint}"
-        ++ map (d: "--device ${escapeShellArg d}") container.devices
-        ++ (mapAttrsToList (k: v: "-e ${escapeShellArg k}=${escapeShellArg v}") container.environment)
-        ++ optional (container.hostname != null)
-        "-h ${escapeShellArg container.hostname}"
-        ++ map (l: "-l ${escapeShellArg l}") container.labels
-        ++ map (p: "-p ${escapeShellArg p}") container.ports
-        ++ optional (container.user != null) "-u ${escapeShellArg container.user}"
-        ++ map (v: "-v ${escapeShellArg v}") container.volumes
-        ++ optional (container.workdir != null) "-w ${escapeShellArg container.workdir}"
-        ++ map escapeShellArg container.extraDockerOptions
-        ++ [container.image]
-        ++ map escapeShellArg container.cmd
-      );
-      ExecStartPre = "-${pkgs.docker}/bin/docker rm -f %n";
+      ExecStartPre = [
+        # The - at the beginning of this rm command denotes that it is optional
+        # (ie if the RM fails because the container, say, doesn't exist, systemd will continue)
+        "-${pkgs.docker}/bin/docker rm -f %n" 
+        "${pkgs.docker}/bin/docker pull ${container.image}"
+        (concatStringsSep " \\\n  " ([
+          "${pkgs.docker}/bin/docker create"
+          "--name=%n"
+          "--log-driver=${container.log-driver}"
+          "--network=${container.network}"
+        ] ++ optional (container.entrypoint != null)
+          "--entrypoint=${escapeShellArg container.entrypoint}"
+          ++ map (d: "--device ${escapeShellArg d}") container.devices
+          ++ (mapAttrsToList (k: v: "-e ${escapeShellArg k}=${escapeShellArg v}") container.environment)
+          ++ optional (container.hostname != null)
+          "-h ${escapeShellArg container.hostname}"
+          ++ map (l: "-l ${escapeShellArg l}") container.labels
+          ++ map (p: "-p ${escapeShellArg p}") container.ports
+          ++ optional (container.user != null) "-u ${escapeShellArg container.user}"
+          ++ map (v: "-v ${escapeShellArg v}") container.volumes
+          ++ optional (container.workdir != null) "-w ${escapeShellArg container.workdir}"
+          ++ map escapeShellArg container.extraDockerOptions
+          ++ [container.image]
+          ++ map escapeShellArg container.cmd
+        ))
+      ];
+      ExecStart = "${pkgs.docker}/bin/docker start -a %n";
       ExecStop = "${pkgs.docker}/bin/docker stop %n";
-      ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
+      ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n"; # see - optional note as above
 
       ### There is no generalized way of supporting `reload` for docker
       ### containers. Some containers may respond well to SIGHUP sent to their
