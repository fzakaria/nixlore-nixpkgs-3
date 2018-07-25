From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] singularity: update module to correctly wrap suid binary
Date: Wed, 25 Jul 2018 03:41:16 +0000
Message-ID: <44075.patch.603379ca069d@nixpkgs.nixlore.dev>
In-Reply-To: <44075@nixpkgs.nixlore.dev>
References: <44075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44075/commits/603379ca069d367d8494ca6382224747c718b88c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/singularity.nix        | 20 -------
 .../modules/programs/singularity/default.nix  | 24 ++++++++
 nixos/modules/programs/singularity/suid.patch | 55 +++++++++++++++++++
 4 files changed, 80 insertions(+), 21 deletions(-)
 delete mode 100644 nixos/modules/programs/singularity.nix
 create mode 100644 nixos/modules/programs/singularity/default.nix
 create mode 100644 nixos/modules/programs/singularity/suid.patch

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ae5084ca2a2a..5daf6ce251e5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -116,7 +116,7 @@
   ./programs/shadow.nix
   ./programs/shell.nix
   ./programs/spacefm.nix
-  ./programs/singularity.nix
+  ./programs/singularity/default.nix
   ./programs/ssh.nix
   ./programs/ssmtp.nix
   ./programs/sysdig.nix
diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
deleted file mode 100644
index 86153d933855..000000000000
--- a/nixos/modules/programs/singularity.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ config, pkgs, lib, ... }:
-
-with lib;
-let
-  cfg = config.programs.singularity;
-in {
-  options.programs.singularity = {
-    enable = mkEnableOption "Singularity";
-  };
-
-  config = mkIf cfg.enable {
-      environment.systemPackages = [ pkgs.singularity ];
-      systemd.tmpfiles.rules = [ "d /var/singularity/mnt/session 0770 root root -"
-                                 "d /var/singularity/mnt/final 0770 root root -"
-                                 "d /var/singularity/mnt/overlay 0770 root root -"
-                                 "d /var/singularity/mnt/container 0770 root root -"
-                                 "d /var/singularity/mnt/source 0770 root root -"];
-  };
-
-}
diff --git a/nixos/modules/programs/singularity/default.nix b/nixos/modules/programs/singularity/default.nix
new file mode 100644
index 000000000000..a3186166ee51
--- /dev/null
+++ b/nixos/modules/programs/singularity/default.nix
@@ -0,0 +1,24 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.programs.singularity;
+  singularity = pkgs.singularity.overrideAttrs (attrs : {
+    patches = [ ./suid.patch ];
+  });
+in {
+  options.programs.singularity = {
+    enable = mkEnableOption "Singularity";
+  };
+
+  config = mkIf cfg.enable {
+      environment.systemPackages = [ singularity ];
+      security.wrappers.singularity-suid.source = "${singularity}/libexec/singularity/bin/starter-suid";
+      systemd.tmpfiles.rules = [ "d /var/singularity/mnt/session 0770 root root -"
+                                 "d /var/singularity/mnt/final 0770 root root -"
+                                 "d /var/singularity/mnt/overlay 0770 root root -"
+                                 "d /var/singularity/mnt/container 0770 root root -"
+                                 "d /var/singularity/mnt/source 0770 root root -"];
+  };
+
+}
diff --git a/nixos/modules/programs/singularity/suid.patch b/nixos/modules/programs/singularity/suid.patch
new file mode 100644
index 000000000000..4b956351211a
--- /dev/null
+++ b/nixos/modules/programs/singularity/suid.patch
@@ -0,0 +1,55 @@
+diff --git source/src/cmd/singularity/cli/actions.go source/src/cmd/singularity/cli/actions.go
+index d3f46be..381dc6b 100644
+--- source/src/cmd/singularity/cli/actions.go
++++ source/src/cmd/singularity/cli/actions.go
+@@ -261,7 +261,7 @@ func execStarter(cobraCmd *cobra.Command, image string, args []string, name stri
+ 	uid := uint32(os.Getuid())
+ 	gid := uint32(os.Getgid())
+ 
+-	starter := buildcfg.LIBEXECDIR + "/singularity/bin/starter-suid"
++	starter := "/run/wrappers/bin/singularity-suid"
+ 
+ 	engineConfig := singularity.NewConfig()
+ 
+diff --git source/src/cmd/singularity/cli/inspect.go source/src/cmd/singularity/cli/inspect.go
+index 165b294..c5c7e02 100644
+--- source/src/cmd/singularity/cli/inspect.go
++++ source/src/cmd/singularity/cli/inspect.go
+@@ -18,7 +18,6 @@ import (
+ 	"github.com/opencontainers/runtime-tools/generate"
+ 	"github.com/spf13/cobra"
+ 	"github.com/sylabs/singularity/src/docs"
+-	"github.com/sylabs/singularity/src/pkg/buildcfg"
+ 	"github.com/sylabs/singularity/src/pkg/sylog"
+ 	"github.com/sylabs/singularity/src/pkg/util/exec"
+ 
+@@ -197,7 +196,7 @@ var InspectCmd = &cobra.Command{
+ }
+ 
+ func getFileContent(abspath, name string, args []string) (string, error) {
+-	starter := buildcfg.LIBEXECDIR + "/singularity/bin/starter-suid"
++	starter := "/run/wrappers/bin/singularity-suid"
+ 	procname := "Singularity inspect"
+ 	Env := []string{sylog.GetEnvVar(), "SRUNTIME=singularity"}
+ 
+diff --git source/src/cmd/singularity/cli/run_help.go source/src/cmd/singularity/cli/run_help.go
+index 771ed68..4918ffd 100644
+--- source/src/cmd/singularity/cli/run_help.go
++++ source/src/cmd/singularity/cli/run_help.go
+@@ -15,7 +15,6 @@ import (
+ 	"github.com/opencontainers/runtime-tools/generate"
+ 	"github.com/spf13/cobra"
+ 	"github.com/sylabs/singularity/src/docs"
+-	"github.com/sylabs/singularity/src/pkg/buildcfg"
+ 	"github.com/sylabs/singularity/src/pkg/sylog"
+ 	"github.com/sylabs/singularity/src/pkg/util/exec"
+ 	"github.com/sylabs/singularity/src/runtime/engines/config"
+@@ -44,7 +43,7 @@ var RunHelpCmd = &cobra.Command{
+ 		abspath, err := filepath.Abs(args[0])
+ 		name := filepath.Base(abspath)
+ 		a := []string{"/bin/cat", "/.singularity.d/runscript.help"}
+-		starter := buildcfg.LIBEXECDIR + "/singularity/bin/starter-suid"
++		starter := "/run/wrappers/bin/singularity-suid"
+ 		procname := "Singularity help"
+ 		Env := []string{sylog.GetEnvVar(), "SRUNTIME=singularity"}
+ 
