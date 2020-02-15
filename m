From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos containers: cleanups for atomic restart * machinectl terminate during container start was a hack, probably wrong one * use "systemctl restart" consistently for declarative and imperative containers * fix "nixos-container terminate" command. We have to notify systemd we want unit to be stopped, because otherwise it will be started back due to restart on failure policy. * add a bit docs to stop/terminate/destroy, to clarify which one does what * add missing "nixos-container restart" docs
Date: Sat, 15 Feb 2020 08:51:28 +0000
Message-ID: <80169.patch.39a972848044@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169/commits/39a97284804417ff939b9b9b9f1da220cee75ca1
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix        |  4 +---
 .../nixos-container/nixos-container.pl             | 14 ++++++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index affff2661ac3..41c318f9a19a 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -158,9 +158,6 @@ let
 
   preStartScript = cfg:
     ''
-      # Clean up existing machined registration and interfaces.
-      machinectl terminate "$INSTANCE" 2> /dev/null || true
-
       if [ -n "$HOST_ADDRESS" ]  || [ -n "$LOCAL_ADDRESS" ] ||
          [ -n "$HOST_ADDRESS6" ] || [ -n "$LOCAL_ADDRESS6" ]; then
         ip link del dev "ve-$INSTANCE" 2> /dev/null || true
@@ -710,6 +707,7 @@ in
 
       preStop = "machinectl poweroff $INSTANCE";
 
+      stopIfChanged = false;
       restartIfChanged = false;
 
       serviceConfig = serviceDirectives dummyConfig;
diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
index 0ba0d5546a09..4399826d804e 100755
--- a/pkgs/tools/virtualization/nixos-container/nixos-container.pl
+++ b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
@@ -25,7 +25,7 @@ Usage: nixos-container list
        nixos-container create <container-name>
          [--nixos-path <path>]
          [--system-path <path>]
-         [--config <string>]
+         [--config <string>]  -- config without outer braces, for example 'services.nginx.enable = true;'
          [--config-file <path>]
          [--flake <flakeref>]
          [--ensure-unique-name]
@@ -34,12 +34,13 @@ Usage: nixos-container list
          [--port <port>]
          [--host-address <string>]
          [--local-address <string>]
-       nixos-container destroy <container-name>
        nixos-container start <container-name>
-       nixos-container stop <container-name>
-       nixos-container terminate <container-name>
        nixos-container status <container-name>
        nixos-container update <container-name>
+       nixos-container restart <container-name>
+       nixos-container stop <container-name>  -- shutdown container cleanly, wait until stopped
+       nixos-container terminate <container-name> -- halt container, like hard poweroff
+       nixos-container destroy <container-name> -- terminate (halt) container and remove state data
          [--config <string>]
          [--config-file <path>]
          [--flake <flakeref>]
@@ -272,6 +273,7 @@ sub isContainerRunning {
 
 sub terminateContainer {
     my $leader = getLeader;
+    system("systemctl", "stop", "--no-block", "container\@$containerName");
     system("machinectl", "terminate", $containerName) == 0
         or die "$0: failed to terminate container\n";
     # Wait for the leader process to exit
@@ -295,8 +297,8 @@ sub stopContainer {
 }
 
 sub restartContainer {
-    stopContainer;
-    startContainer;
+    system("systemctl", "restart", "container\@$containerName") == 0
+        or die "$0: failed to restart container\n";
 }
 
 # Run a command in the container.
