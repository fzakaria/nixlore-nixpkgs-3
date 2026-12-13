From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/system/services/fcron: init
Date: Sun, 13 Dec 2026 11:35:14 +0000
Message-ID: <601807.patch.b0d9e8bc2068@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/b0d9e8bc206892e73c98e48631f12ae854b505cf
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/documentation/modular-services.nix   |   1 +
 pkgs/by-name/fc/fcron/package.nix             |   5 +
 pkgs/by-name/fc/fcron/service.nix             | 172 ++++++++++++++++++
 3 files changed, 178 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcron/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..af09fcfcb504 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -23,6 +23,7 @@ let
         fakeSubmodule pkgs.autopush-rs.services.autoconnect;
       "<imports = [ pkgs.autopush-rs.services.autoendpoint ]>" =
         fakeSubmodule pkgs.autopush-rs.services.autoendpoint;
+      "<imports = [ pkgs.fcron.services.default ]>" = fakeSubmodule pkgs.fcron.services.default;
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
       "<imports = [ pkgs.git-pages.services.default ]>" = fakeSubmodule pkgs.git-pages.services.default;
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
index e679b153544c..335fe85fed55 100644
--- a/pkgs/by-name/fc/fcron/package.nix
+++ b/pkgs/by-name/fc/fcron/package.nix
@@ -17,6 +17,7 @@
   lynx,
   openjade,
   python3,
+  pkgs,
   sendmailProgram ?
     if lib.meta.availableOn stdenv.hostPlatform busybox then "${busybox}/sbin/sendmail" else null,
   editorProgram ? if lib.meta.availableOn stdenv.hostPlatform vim then "${vim}/bin/vi" else null,
@@ -125,6 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    services.default = {
+      imports = [ (lib.modules.importApply ./service.nix { inherit pkgs; }) ];
+      fcron.package = lib.mkDefault finalAttrs.finalPackage;
+    };
     tests.nixos = nixosTests.fcron;
     updateScript = nix-update-script {
       extraArgs = [
diff --git a/pkgs/by-name/fc/fcron/service.nix b/pkgs/by-name/fc/fcron/service.nix
new file mode 100644
index 000000000000..148715d6a6d9
--- /dev/null
+++ b/pkgs/by-name/fc/fcron/service.nix
@@ -0,0 +1,172 @@
+# Non-module dependencies (`importApply`)
+{ pkgs }:
+
+# Service module
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    literalExpression
+    mkOption
+    mkPackageOption
+    optionalString
+    types
+    ;
+
+  cfg = config.fcron;
+
+  allowDenyFile =
+    name: users: pkgs.writeText "fcron.${name}" (lib.concatMapStrings (u: "${u}\n") users);
+
+  fcronConf = pkgs.writeText "fcron.conf" ''
+    fcrontabs   =       /var/spool/fcron
+    pidfile     =       /run/fcron.pid
+    fifofile    =       /run/fcron.fifo
+    fcronallow  =       ${allowDenyFile "allow" cfg.allow}
+    fcrondeny   =       ${allowDenyFile "deny" cfg.deny}
+    shell       =       /bin/sh
+    sendmail    =       ${cfg.sendmail}
+    editor      =       ${cfg.editor}
+  '';
+
+  mkIntOption =
+    defaultInt: description:
+    lib.mkOption {
+      default = defaultInt;
+      description = description;
+      type = types.int;
+    };
+
+  mkStrOption =
+    default: description:
+    lib.mkOption {
+      inherit default description;
+      type = types.str;
+    };
+
+  mkStrListOption =
+    list: description:
+    lib.mkOption {
+      default = list;
+      description = description;
+      type = types.listOf types.str;
+    };
+
+  systab = pkgs.writeText "fcron-systab" ''
+    SHELL=${getExe cfg.systemCronJobs.shell}
+    PATH=${cfg.systemCronJobs.path}
+    ${optionalString (cfg.systemCronJobs.mailto != null) ''
+      MAILTO="${cfg.systemCronJobs.mailto}"
+    ''}
+    NIX_CONF_DIR=/etc/nix
+    ${lib.concatMapStrings (job: job + "\n") cfg.systemCronJobs.jobs}
+    ${cfg.systab}
+  '';
+in
+{
+  _class = "service";
+
+  options = {
+    fcron = {
+      package = mkPackageOption pkgs "fcron" {
+        example = "pkgs.fcron";
+        extraDescription = "The fcron package that provided this module.";
+      };
+
+      allow = mkStrListOption [ "all" ] ''
+        Users allowed to use fcrontab and fcrondyn (one name per
+        line, `all` for everyone).
+      '';
+
+      deny = mkStrListOption [ ] "Users forbidden from using fcron.";
+
+      maxSerialJobs = mkIntOption 1 "Maximum number of serial jobs which can run simultaneously.";
+
+      queuelen = mkIntOption 0 "Number of jobs the serial queue and the lavg queue can contain.";
+
+      systab = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''The "system" crontab contents.'';
+      };
+
+      systemCronJobs = mkOption {
+        description = "Structured settings used to generate the system fcrontab.";
+        default = { };
+        type = types.submodule {
+          options = {
+            shell = mkPackageOption pkgs "zsh" {
+              example = "bash";
+              extraDescription = "The shell used for system cron jobs.";
+            };
+
+            path = mkStrOption "/run/current-system/sw/bin:/run/current-system/sw/sbin" "PATH value used for system cron jobs.";
+
+            mailto = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "Email address to which job output will be mailed.";
+            };
+
+            jobs = mkStrListOption [ ] "System cron job lines to include in the generated systab." // {
+              example = literalExpression ''[ "* * * * * root echo hello" ]'';
+
+            };
+          };
+        };
+      };
+
+      sendmail = mkStrOption "/run/wrappers/bin/sendmail" "Path to the sendmail-compatible binary used by fcron.";
+
+      editor = mkStrOption "/run/current-system/sw/bin/vi" "Path to the editor used by fcrontab.";
+
+    };
+  };
+
+  config = {
+    process.argv = [
+      (lib.getExe' cfg.package "fcron")
+      "-f"
+      "-c"
+      "${fcronConf}"
+      "-m"
+      (toString cfg.maxSerialJobs)
+    ]
+    ++ lib.optionals (cfg.queuelen > 0) [
+      "-q"
+      (toString cfg.queuelen)
+    ];
+
+    # Expose generated files for inspection and for systemd integration.
+    configData."fcron.conf".source = fcronConf;
+    configData."fcron.allow".source = allowDenyFile "allow" cfg.allow;
+    configData."fcron.deny".source = allowDenyFile "deny" cfg.deny;
+    configData."systab".source = systab;
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "fcron daemon";
+      documentation = [ "man:fcron(8)" ];
+      after = [ "local-fs.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ cfg.package ];
+
+      preStart = ''
+        install --mode 0770 --directory /var/spool/fcron
+        ${lib.getExe' cfg.package "fcrontab"} -u systab -c ${fcronConf} - < ${systab}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ guelakais ];
+}
