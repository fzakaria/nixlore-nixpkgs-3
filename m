From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add cleantmp service
Date: Tue, 11 Oct 2016 21:15:01 +0000
Message-ID: <19463.patch.b511a21ad5d2@nixpkgs.nixlore.dev>
In-Reply-To: <19463@nixpkgs.nixlore.dev>
References: <19463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19463/commits/b511a21ad5d272e1587cef775973f8031b015568
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/system/cleantmp.nix | 137 +++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/system/cleantmp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7070386c3ca1..a0072f13581e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -468,6 +468,7 @@
   ./services/security/torify.nix
   ./services/security/tor.nix
   ./services/security/torsocks.nix
+  ./services/system/cleantmp.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/kerberos.nix
diff --git a/nixos/modules/services/system/cleantmp.nix b/nixos/modules/services/system/cleantmp.nix
new file mode 100644
index 000000000000..446c7f14eb16
--- /dev/null
+++ b/nixos/modules/services/system/cleantmp.nix
@@ -0,0 +1,137 @@
+{pkgs, config, lib, ...}:
+
+let
+  inherit (lib) optionalString concatStringsSep mkOption mkIf;
+  cfg = config.services.cleanTmp;
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.cleanTmp = {
+
+      enable = mkOption {
+        default = false;
+        description = ''
+          Enable the tmp file cleaning service
+        '';
+      };
+
+      startAt = mkOption {
+        default = "daily";
+        description = ''
+          A systemd.time(5) string for how often to run
+        '';
+      };
+
+      time = mkOption {
+        default = "7d";
+        description = ''
+          The threshold for removing files. If the file has not been accessed
+          for time, the file is removed. The time argument is a number with an
+          optional single-character suffix specifying the units: m for minutes,
+          h for hours, d for days. If no suffix is specified, time is in hours.
+        '';
+      };
+
+      dirs = mkOption {
+        default = ["/tmp"];
+        description = ''
+          A list of directories to clean
+        '';
+      };
+
+      mtime = mkOption {
+        default = false;
+        description = ''
+          Make the decision about deleting a file based on the file's mtime
+          (modification time) instead of the atime.
+        '';
+      };
+
+      ctime = mkOption {
+        default = false;
+        description = ''
+          Make the decision about deleting a file based on the file's ctime
+          (inode change time) instead of the atime for directories, make the
+          decision based on the mtime.
+        '';
+      };
+
+      dirmtime = mkOption {
+        default = false;
+        description = ''
+          Make the decision about deleting a directory based on the directory's
+          mtime (modification time) instead of the atime; completely ignore
+          atime for directories.
+        '';
+      };
+
+      all = mkOption {
+        default = false;
+        description = ''
+          Remove all file types, not just regular files, symbolic links and
+          directories. On systems where tmpwatch can remove unused sockets, make
+          the decision only based on file times, ignoring possible use of the
+          socket.
+        '';
+      };
+
+      nodirs = mkOption {
+        default = false;
+        description = ''
+          Do not attempt to remove directories, even if they are empty.
+        '';
+      };
+
+      force = mkOption {
+        default = false;
+        description = ''
+          Remove root-owned files even if root doesn't have write access (akin
+          to rm -f);
+        '';
+      };
+
+      nosymlinks = mkOption {
+        default = false;
+        description = ''
+          Do not attempt to remove symbolic links.
+        '';
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.cleanTmp.enable {
+
+    systemd.services.cleantmp = {
+      description = "Periodic tmp file cleaner";
+      wantedBy = [ "multi-user.target" ];
+      startAt = cfg.startAt;
+      serviceConfig = {
+        ExecStart = pkgs.writeScript "cleantmp" ''
+          #!${pkgs.bash}/bin/bash
+
+          ${pkgs.tmpwatch}/bin/tmpwatch \
+            ${optionalString cfg.mtime "-m"} \
+            ${optionalString cfg.ctime "-c"} \
+            ${optionalString cfg.dirmtime "-M"} \
+            ${optionalString cfg.all "-a"} \
+            ${optionalString cfg.nodirs "-n"} \
+            ${optionalString cfg.force "-f"} \
+            ${optionalString cfg.nosymlinks "-l"} \
+            ${cfg.time} ${concatStringsSep " " cfg.dirs}
+        '';
+      };
+    };
+
+  };
+
+}
