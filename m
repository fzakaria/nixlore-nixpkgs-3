From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Nixos/system: made tmpfiles generator backend switchable
Date: Mon, 07 Dec 2026 12:51:03 +0000
Message-ID: <598753.patch.f54b7acf2217@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/f54b7acf2217ab06e6eb979fd2597a3e5fb11a2b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/tmpfiles.nix  | 407 +++++++++---------
 1 file changed, 211 insertions(+), 196 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 69d1628c85f0..a4241bce9a5d 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -148,6 +148,17 @@ let
 in
 {
   options = {
+    system.tmpfiles.systemd = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable declarative management of volatile/temporary files
+          and directories via tmpfiles.d rules.
+        '';
+      };
+    };
+
     systemd.tmpfiles.rules = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -194,229 +205,233 @@ in
     };
   };
 
-  config = {
-    warnings =
-      let
-        paths = lib.filter (path: path != null && lib.hasPrefix "/etc/tmpfiles.d/" path) (
-          map (path: path.target) config.boot.initrd.systemd.storePaths
-        );
-      in
-      lib.optional (lib.length paths > 0) (
-        lib.concatStringsSep " " [
-          "Files inside /etc/tmpfiles.d in the initrd need to be created with"
-          "boot.initrd.systemd.tmpfiles.settings."
-          "Creating them by hand using boot.initrd.systemd.contents or"
-          "boot.initrd.systemd.storePaths will lead to errors in the future."
-          "Found these problematic files: ${lib.concatStringsSep ", " paths}"
-        ]
-      )
-      ++ (lib.flatten (
-        lib.mapAttrsToList (
-          name: paths:
+  config = mkMerge [
+    {
+      warnings =
+        let
+          paths = lib.filter (path: path != null && lib.hasPrefix "/etc/tmpfiles.d/" path) (
+            map (path: path.target) config.boot.initrd.systemd.storePaths
+          );
+        in
+        lib.optional (lib.length paths > 0) (
+          lib.concatStringsSep " " [
+            "Files inside /etc/tmpfiles.d in the initrd need to be created with"
+            "boot.initrd.systemd.tmpfiles.settings."
+            "Creating them by hand using boot.initrd.systemd.contents or"
+            "boot.initrd.systemd.storePaths will lead to errors in the future."
+            "Found these problematic files: ${lib.concatStringsSep ", " paths}"
+          ]
+        )
+        ++ (lib.flatten (
           lib.mapAttrsToList (
-            path: entries:
+            name: paths:
             lib.mapAttrsToList (
-              type': entry:
-              lib.optional (lib.match ''.*\\([nrt]|x[0-9A-Fa-f]{2}).*'' entry.argument != null) (
-                lib.concatStringsSep " " [
-                  "The argument option of ${name}.${type'}.${path} appears to"
-                  "contain escape sequences, which will be escaped again."
-                  "Unescape them if this is not intended: \"${entry.argument}\""
-                ]
-              )
-            ) entries
-          ) paths
-        ) cfg.settings
-      ));
-
-    systemd.additionalUpstreamSystemUnits = [
-      "systemd-tmpfiles-clean.service"
-      "systemd-tmpfiles-clean.timer"
-      "systemd-tmpfiles-setup-dev-early.service"
-      "systemd-tmpfiles-setup-dev.service"
-      "systemd-tmpfiles-setup.service"
-    ];
-
-    systemd.additionalUpstreamUserUnits = [
-      "systemd-tmpfiles-clean.service"
-      "systemd-tmpfiles-clean.timer"
-      "systemd-tmpfiles-setup.service"
-    ];
-
-    # Allow systemd-tmpfiles to be restarted by switch-to-configuration. This
-    # service is not pulled into the normal boot process. It only exists for
-    # switch-to-configuration.
-    #
-    # This needs to be a separate unit because it does not execute
-    # systemd-tmpfiles with `--boot` as that is supposed to only be executed
-    # once at boot time.
-    #
-    # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
-    systemd.services."systemd-tmpfiles-resetup" = {
-      description = "Re-setup tmpfiles on a system that is already running.";
-
-      requiredBy = [ "sysinit-reactivation.target" ];
-      after = [
-        "local-fs.target"
-        "systemd-sysusers.service"
-        "systemd-journald.service"
-      ];
-      before = [
-        "sysinit-reactivation.target"
-        "shutdown.target"
-      ];
-      conflicts = [ "shutdown.target" ];
-      restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
-
-      unitConfig.DefaultDependencies = false;
-
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        ExecStart = "systemd-tmpfiles --create --remove --exclude-prefix=/dev";
-        SuccessExitStatus = "DATAERR CANTCREAT";
-        ImportCredential = [
-          "tmpfiles.*"
-          "loging.motd"
-          "login.issue"
-          "network.hosts"
-          "ssh.authorized_keys.root"
-        ];
-        RestrictSUIDSGID = false;
+              path: entries:
+              lib.mapAttrsToList (
+                type': entry:
+                lib.optional (lib.match ''.*\\([nrt]|x[0-9A-Fa-f]{2}).*'' entry.argument != null) (
+                  lib.concatStringsSep " " [
+                    "The argument option of ${name}.${type'}.${path} appears to"
+                    "contain escape sequences, which will be escaped again."
+                    "Unescape them if this is not intended: \"${entry.argument}\""
+                  ]
+                )
+              ) entries
+            ) paths
+          ) cfg.settings
+        ));
+
+      environment.etc = {
+        "tmpfiles.d".source =
+          (pkgs.symlinkJoin {
+            name = "tmpfiles.d";
+            paths = map (p: p + "/lib/tmpfiles.d") cfg.packages;
+            postBuild = ''
+              for i in $(cat $pathsPath); do
+                (test -d "$i" && test $(ls "$i"/*.conf | wc -l) -ge 1) || (
+                  echo "ERROR: The path '$i' from systemd.tmpfiles.packages contains no *.conf files."
+                  exit 1
+                )
+              done
+            ''
+            + concatMapStrings (
+              name:
+              optionalString (hasTmpfilesPrefix name) ''
+                rm -f $out/${removeTmpFilesPrefix name}
+              ''
+            ) config.system.build.etc.passthru.targets;
+          })
+          + "/*";
+        "mtab" = {
+          mode = "direct-symlink";
+          source = "/proc/mounts";
+        };
       };
-    };
 
-    environment.etc = {
-      "tmpfiles.d".source =
-        (pkgs.symlinkJoin {
-          name = "tmpfiles.d";
-          paths = map (p: p + "/lib/tmpfiles.d") cfg.packages;
-          postBuild = ''
-            for i in $(cat $pathsPath); do
-              (test -d "$i" && test $(ls "$i"/*.conf | wc -l) -ge 1) || (
-                echo "ERROR: The path '$i' from systemd.tmpfiles.packages contains no *.conf files."
-                exit 1
-              )
-            done
-          ''
-          + concatMapStrings (
-            name:
-            optionalString (hasTmpfilesPrefix name) ''
-              rm -f $out/${removeTmpFilesPrefix name}
-            ''
-          ) config.system.build.etc.passthru.targets;
+      systemd.tmpfiles.packages = [
+        # Default tmpfiles rules provided by systemd
+        (pkgs.runCommand "systemd-default-tmpfiles" { } ''
+          mkdir -p $out/lib/tmpfiles.d
+          cd $out/lib/tmpfiles.d
+
+          ln -s "${systemd}/example/tmpfiles.d/credstore.conf"
+          ln -s "${systemd}/example/tmpfiles.d/home.conf"
+          ln -s "${systemd}/example/tmpfiles.d/journal-nocow.conf"
+          ${optionalString systemd.withPortabled ''ln -s "${systemd}/example/tmpfiles.d/portables.conf"''}
+          ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
+          ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
+          ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
+          ${optionalString systemd.withMachined ''ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"''}
+          ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
+          ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
+          ln -s "${systemd}/example/tmpfiles.d/var.conf"
+          ln -s "${systemd}/example/tmpfiles.d/x11.conf"
+        '')
+        # User-specified tmpfiles rules
+        (pkgs.writeTextFile {
+          name = "nixos-tmpfiles.d";
+          destination = "/lib/tmpfiles.d/00-nixos.conf";
+          text = ''
+            # This file is created automatically and should not be modified.
+            # Please change the option ‘systemd.tmpfiles.rules’ instead.
+
+            ${concatStringsSep "\n" cfg.rules}
+          '';
         })
-        + "/*";
-      "mtab" = {
-        mode = "direct-symlink";
-        source = "/proc/mounts";
+      ]
+      ++ (mapAttrsToList (
+        name: paths: pkgs.writeTextDir "lib/tmpfiles.d/${name}.conf" (mkRuleFileContent paths)
+      ) cfg.settings);
+
+      systemd.tmpfiles.rules = [
+        "d  /run/lock                          0755 root root - -"
+        "d  /var/db                            0755 root root - -"
+        "L  /var/lock                          -    -    -    - ../run/lock"
+      ]
+      # Boot-time cleanup
+      ++ [
+        "R! /etc/group.lock                    -    -    -    - -"
+        "R! /etc/passwd.lock                   -    -    -    - -"
+        "R! /etc/shadow.lock                   -    -    -    - -"
+      ];
+
+      boot.initrd.systemd.contents."/etc/tmpfiles.d" = mkIf (initrdCfg.settings != { }) {
+        source = pkgs.linkFarm "initrd-tmpfiles.d" (
+          mapAttrsToList (name: paths: {
+            name = "${name}.conf";
+            path = pkgs.writeText "${name}.conf" (mkRuleFileContent paths);
+          }) initrdCfg.settings
+        );
       };
-    };
 
-    systemd.tmpfiles.packages = [
-      # Default tmpfiles rules provided by systemd
-      (pkgs.runCommand "systemd-default-tmpfiles" { } ''
-        mkdir -p $out/lib/tmpfiles.d
-        cd $out/lib/tmpfiles.d
-
-        ln -s "${systemd}/example/tmpfiles.d/credstore.conf"
-        ln -s "${systemd}/example/tmpfiles.d/home.conf"
-        ln -s "${systemd}/example/tmpfiles.d/journal-nocow.conf"
-        ${optionalString systemd.withPortabled ''ln -s "${systemd}/example/tmpfiles.d/portables.conf"''}
-        ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
-        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
-        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
-        ${optionalString systemd.withMachined ''ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"''}
-        ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
-        ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
-        ln -s "${systemd}/example/tmpfiles.d/var.conf"
-        ln -s "${systemd}/example/tmpfiles.d/x11.conf"
-      '')
-      # User-specified tmpfiles rules
-      (pkgs.writeTextFile {
-        name = "nixos-tmpfiles.d";
-        destination = "/lib/tmpfiles.d/00-nixos.conf";
-        text = ''
-          # This file is created automatically and should not be modified.
-          # Please change the option ‘systemd.tmpfiles.rules’ instead.
-
-          ${concatStringsSep "\n" cfg.rules}
-        '';
-      })
-    ]
-    ++ (mapAttrsToList (
-      name: paths: pkgs.writeTextDir "lib/tmpfiles.d/${name}.conf" (mkRuleFileContent paths)
-    ) cfg.settings);
-
-    systemd.tmpfiles.rules = [
-      "d  /run/lock                          0755 root root - -"
-      "d  /var/db                            0755 root root - -"
-      "L  /var/lock                          -    -    -    - ../run/lock"
-    ]
-    # Boot-time cleanup
-    ++ [
-      "R! /etc/group.lock                    -    -    -    - -"
-      "R! /etc/passwd.lock                   -    -    -    - -"
-      "R! /etc/shadow.lock                   -    -    -    - -"
-    ];
-
-    boot.initrd.systemd = {
-      additionalUpstreamUnits = [
+    }
+
+    (mkIf config.system.tmpfiles.systemd.enable {
+      systemd.additionalUpstreamSystemUnits = [
+        "systemd-tmpfiles-clean.service"
+        "systemd-tmpfiles-clean.timer"
         "systemd-tmpfiles-setup-dev-early.service"
         "systemd-tmpfiles-setup-dev.service"
         "systemd-tmpfiles-setup.service"
       ];
 
-      # override to exclude the prefix /sysroot, because it is not necessarily set up when the unit starts
-      services.systemd-tmpfiles-setup.serviceConfig = {
-        ExecStart = [
-          ""
-          "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --exclude-prefix=/sysroot"
-        ];
-      };
+      systemd.additionalUpstreamUserUnits = [
+        "systemd-tmpfiles-clean.service"
+        "systemd-tmpfiles-clean.timer"
+        "systemd-tmpfiles-setup.service"
+      ];
 
-      # sets up files under the prefix /sysroot, after the hierarchy is available and before nixos activation
-      services.systemd-tmpfiles-setup-sysroot = {
-        description = "Create Volatile Files and Directories in the Real Root";
-        after = [ "initrd-fs.target" ];
-        before = [
-          "initrd.target"
-          "shutdown.target"
-          "initrd-switch-root.target"
+      # Allow systemd-tmpfiles to be restarted by switch-to-configuration. This
+      # service is not pulled into the normal boot process. It only exists for
+      # switch-to-configuration.
+      #
+      # This needs to be a separate unit because it does not execute
+      # systemd-tmpfiles with `--boot` as that is supposed to only be executed
+      # once at boot time.
+      #
+      # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
+      systemd.services."systemd-tmpfiles-resetup" = {
+        description = "Re-setup tmpfiles on a system that is already running.";
+
+        requiredBy = [ "sysinit-reactivation.target" ];
+        after = [
+          "local-fs.target"
+          "systemd-sysusers.service"
+          "systemd-journald.service"
         ];
-        conflicts = [
+        before = [
+          "sysinit-reactivation.target"
           "shutdown.target"
-          "initrd-switch-root.target"
         ];
-        wantedBy = [ "initrd.target" ];
+        conflicts = [ "shutdown.target" ];
+        restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
+
+        unitConfig.DefaultDependencies = false;
+
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
-          ExecStart = "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --prefix=/sysroot";
-          SuccessExitStatus = [ "DATAERR CANTCREAT" ];
+          ExecStart = "systemd-tmpfiles --create --remove --exclude-prefix=/dev";
+          SuccessExitStatus = "DATAERR CANTCREAT";
           ImportCredential = [
             "tmpfiles.*"
-            "login.motd"
+            "loging.motd"
             "login.issue"
             "network.hosts"
             "ssh.authorized_keys.root"
           ];
+          RestrictSUIDSGID = false;
         };
-        unitConfig = {
-          DefaultDependencies = false;
-          RefuseManualStop = true;
-        };
-
       };
 
-      contents."/etc/tmpfiles.d" = mkIf (initrdCfg.settings != { }) {
-        source = pkgs.linkFarm "initrd-tmpfiles.d" (
-          mapAttrsToList (name: paths: {
-            name = "${name}.conf";
-            path = pkgs.writeText "${name}.conf" (mkRuleFileContent paths);
-          }) initrdCfg.settings
-        );
+      boot.initrd.systemd = {
+        additionalUpstreamUnits = [
+          "systemd-tmpfiles-setup-dev-early.service"
+          "systemd-tmpfiles-setup-dev.service"
+          "systemd-tmpfiles-setup.service"
+        ];
+
+        # override to exclude the prefix /sysroot, because it is not necessarily set up when the unit starts
+        services.systemd-tmpfiles-setup.serviceConfig = {
+          ExecStart = [
+            ""
+            "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --exclude-prefix=/sysroot"
+          ];
+        };
+
+        # sets up files under the prefix /sysroot, after the hierarchy is available and before nixos activation
+        services.systemd-tmpfiles-setup-sysroot = {
+          description = "Create Volatile Files and Directories in the Real Root";
+          after = [ "initrd-fs.target" ];
+          before = [
+            "initrd.target"
+            "shutdown.target"
+            "initrd-switch-root.target"
+          ];
+          conflicts = [
+            "shutdown.target"
+            "initrd-switch-root.target"
+          ];
+          wantedBy = [ "initrd.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = "systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev --prefix=/sysroot";
+            SuccessExitStatus = [ "DATAERR CANTCREAT" ];
+            ImportCredential = [
+              "tmpfiles.*"
+              "login.motd"
+              "login.issue"
+              "network.hosts"
+              "ssh.authorized_keys.root"
+            ];
+          };
+          unitConfig = {
+            DefaultDependencies = false;
+            RefuseManualStop = true;
+          };
+        };
       };
-    };
-  };
+    })
+  ];
 }
