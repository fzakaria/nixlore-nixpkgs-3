From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 27 Nov 2019 09:56:37 +0000
Message-ID: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
In-Reply-To: <74316@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316/commits/701dec44f3298fa70e6680e96de0c6d4e49c9a2f
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-nspawn.nix | 186 ++++++++++++++++---
 nixos/tests/systemd-nspawn-options.nix       |  98 ++++++++++
 2 files changed, 260 insertions(+), 24 deletions(-)
 create mode 100644 nixos/tests/systemd-nspawn-options.nix

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 06ea5ee49f72..8fdb82161ee3 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -26,7 +26,7 @@ let
   checkFiles = checkUnitConfig "Files" [
     (assertOnlyFields [
       "ReadOnly" "Volatile" "Bind" "BindReadOnly" "TemporaryFileSystem"
-      "Overlay" "OverlayReadOnly" "PrivateUsersChown"
+      "Inaccessible" "Overlay" "OverlayReadOnly" "PrivateUsersChown"
     ])
     (assertValueOneOf "ReadOnly" boolValues)
     (assertValueOneOf "Volatile" (boolValues ++ [ "state" ]))
@@ -42,8 +42,113 @@ let
     (assertValueOneOf "VirtualEthernet" boolValues)
   ];
 
+  bindMounts = mkOption {
+    type = with types; attrsOf (submodule {
+      options = {
+        source = mkOption {
+          type = str;
+          default = "";
+          description = "Optional mount source path. If omitted, the specified path will be mounted from the host to the same path in the container.";
+        };
+        mountOption = mkOption {
+          type = str;
+          default = "";
+          description = ''
+            Optional mount options. See
+            <link xlink:href="url">https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html#Mount%20Options</link>
+            for more info.
+          '';
+        };
+      };
+    });
+    default = {};
+    example = { "/nix/store" = { source = "/nix/store"; mountOption = ""; }; };
+    description = "Mount host path into container.";
+  };
+
+  fromBindMounts = mapAttrsToList (dest: { source, mountOption, ... }:
+    if mountOption != "" then "${source}:${dest}:${mountOption}"
+    else if source != "" then "${source}:${dest}"
+    else toString dest);
+
+  fromTmpfsMounts = map (dest:
+    if builtins.isString dest then dest
+    else "${dest.path}:${dest.mountOption}");
+
+  fromInaccessibles = map toString;
+
+  overlayMounts = mkOption {
+    type = with types; attrsOf (listOf str);
+    default = {};
+    example = { "/var" = [ "+/readonly-var" "" ]; };
+    description = "Mount host path into the container.";
+  };
+
+  fromOverlayMounts = mapAttrsToList (dest: sources:
+    if length sources == 0 then throw "Overlay mount source path list is empty."
+    else "${concatStringsSep ":" sources}:${dest}");
+
+  fromVeths = mapAttrsToList (container: host: "${host}:${container}");
+
   instanceOptions = {
-    options = sharedOptions // {
+    options = {
+
+      environment = mkOption {
+        default = {};
+        example = { PATH = "/run/current-system/sw/bin"; };
+        type = with types; attrsOf (nullOr (oneOf [ int str path package ]));
+        description = "Environment variables passed to the container's init.";
+      };
+
+      bind = bindMounts;
+      bindReadOnly = bindMounts;
+
+      temporaryFileSystem = mkOption {
+        type = with types; listOf
+          (oneOf
+            [ str
+              (submodule {
+                options = {
+                  path = mkOption {
+                    type = str;
+                    default = "";
+                    description = "mount destination";
+                  };
+                  mountOption = mkOption {
+                    type = str;
+                    default = "";
+                    description = ''
+                      Mount options. See
+                      <link xlink:href="url">https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html#Mount%20Options</link>
+                      for more info.
+                    '';
+                  };
+                };
+              })
+            ]
+          );
+        default = [];
+        example = [ "/tmp" { path = "/var/tmp"; mountOption = ""; } ];
+        description = "Mount temporary file system into the container.";
+      }; # path or path:opts
+
+      inaccessible = mkOption {
+        type = with types; listOf str;
+        default = [];
+        example = [ "/secret" ];
+        description = "Make the specified path inaccessible in the container.";
+      }; # path
+
+      overlay = overlayMounts; # pathes...:destpath
+      overlayReadOnly = overlayMounts;
+
+      virtualEthernetExtra = mkOption {
+        type = types.attrsOf types.str;
+        default = {};
+        example = { "veth-container" = "veth-host"; };
+        description = "Extra container and host interface names.";
+      };
+
       execConfig = mkOption {
         default = {};
         example = { Parameters = "/bin/sh"; };
@@ -87,16 +192,32 @@ let
     let base = {
       text = ''
         [Exec]
+        ${let env = def.environment;
+          in concatMapStrings (n:
+            let s = optionalString (env."${n}" != null)
+              "Environment=${builtins.toJSON "${n}=${toString env.${n}}"}\n";
+            # systemd max line length is now 1MiB
+            # https://github.com/systemd/systemd/commit/e6dde451a51dc5aaa7f4d98d39b8fe735f73d2af
+            in if stringLength s >= 1048576 then throw "The value of the environment variable ‘${n}’ in systemd service ‘${name}.nspawn is too long." else s) (attrNames env)}
         ${attrsToSection def.execConfig}
 
         [Files]
+        ${ attrsToSection {
+          BindReadOnly = fromBindMounts def.bindReadOnly;
+          Bind = fromBindMounts def.bind;
+          TemporaryFileSystem = fromTmpfsMounts def.temporaryFileSystem;
+          Inaccessible = fromInaccessibles def.inaccessible;
+          OverlayReadOnly = fromOverlayMounts def.overlayReadOnly;
+          Overlay = fromOverlayMounts def.overlay;
+        }}
         ${attrsToSection def.filesConfig}
 
         [Network]
+        ${attrsToSection { VirtualEthernetExtra = fromVeths def.virtualEthernetExtra; }}
         ${attrsToSection def.networkConfig}
       '';
-    } // def;
-    in base // { unit = makeUnit name base; };
+    };
+    in base;
 
 in {
 
@@ -105,29 +226,46 @@ in {
     systemd.nspawn = mkOption {
       default = {};
       type = with types; attrsOf (submodule instanceOptions);
-      description = "Definition of systemd-nspawn configurations.";
+      description = ''
+        Definition of <citerefentry><refentrytitle>systemd.nspawn</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> configurations.
+      '';
+    };
+
+    systemd.disableUnprivilegedNspawn = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        If true, it disables unprivileged systemd-nspawn container so that
+        <literal>/nix</literal> mountpoint in guest NixOS works correctly.
+        It removes <literal>-U</literal> or
+        <literal>--private-users=pick --private-users-chown</literal> options
+        in <literal>serviceConfig.ExecStart</literal> by overriding upstream
+        <literal>systemd-nspawn@.service</literal>.
+        Default is false, because it can break <literal>systemd-nspawn@*.service</literal> having
+        non-default <literal>serviceConfig.ExecStart</literal>.
+      '';
     };
 
   };
 
   config =
-    let
-      units = mapAttrs' (n: v: let nspawnFile = "${n}.nspawn"; in nameValuePair nspawnFile (instanceToUnit nspawnFile v)) cfg;
-    in 
-      mkMerge [
-        (mkIf (cfg != {}) { 
-          environment.etc."systemd/nspawn".source = mkIf (cfg != {}) (generateUnits' false "nspawn" units [] []);
-        })
-        {
-          systemd.targets.multi-user.wants = [ "machines.target" ];
-
-          # Workaround for https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531315437 and https://github.com/systemd/systemd/issues/13622
-          # Once systemd fixes this upstream, we can re-enable -U
-          systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [ 
-            ""  # deliberately empty. signals systemd to override the ExecStart
-            # Only difference between upstream is that we do not pass the -U flag
-            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
-          ];
-        }
-      ];
+    mkMerge [
+      (mkIf (cfg != {}) {
+        environment.etc = mapAttrs' (n: v:
+          let nspawnFile = "${n}.nspawn";
+          in nameValuePair "systemd/nspawn/${nspawnFile}" (instanceToUnit nspawnFile v)
+          ) cfg;
+      })
+      { systemd.targets.multi-user.wants = [ "machines.target" ]; }
+      (mkIf config.systemd.disableUnprivilegedNspawn {
+        # Workaround for https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531315437 and https://github.com/systemd/systemd/issues/13622
+        # Once systemd fixes this upstream, we can re-enable -U
+        systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [
+          ""  # deliberately empty. signals systemd to override the ExecStart
+          # Only difference between upstream is that we do not pass the -U flag
+          "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
+        ];
+      })
+    ];
 }
diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
new file mode 100644
index 000000000000..dc77d50c19c1
--- /dev/null
+++ b/nixos/tests/systemd-nspawn-options.nix
@@ -0,0 +1,98 @@
+# Test for NixOS container options.
+let nixos =
+  import <nixpkgs/nixos/lib/eval-config.nix> {
+    modules = [
+      ({...}: {
+        config = {
+          boot.isContainer = true;
+          networking.useDHCP = false;
+        };
+      })
+    ];
+  };
+in
+
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "systemd-nspawn-options";
+
+  machine =
+    { pkgs, ... }:
+    {
+      systemd.nspawn.test-container = {
+        environment = {
+          IN_CONTAINER = 1;
+          PATH = "${pkgs.coreutils}/bin:${pkgs.utillinux}/bin:${pkgs.openresolv}/bin";
+        };
+        bind = {
+          "/nix/var/nix/gcroots".source = "/nix/var/nix/gcroots/per-container/test-container";
+          "/nix/var/nix/profiles".source = "/nix/var/nix/profiles/per-container/test-container";
+        };
+        bindReadOnly = {
+          "/nix/store" = { source = "/nix/store"; mountOption = "norbind"; };
+          "/nix/var/nix/daemon-socket".source = "/nix/var/nix/daemon-socket";
+          "/nix/var/nix/db" = {};
+        };
+        temporaryFileSystem = [ "/tmp" { path = "/var/tmp"; mountOption = "mode=777"; } ];
+        inaccessible = [ "/home" "/srv" ];
+        # overlay = { "/usr" = [ "+/usr" "" ]; };
+        # overlayReadOnly = { "/lib64" = [ "/lib" "/usr/lib64" ]; };
+        virtualEthernetExtra = { "veth-container" = "veth-host"; };
+        execConfig = {
+          Boot = false;
+          Parameters = "${nixos.config.system.build.toplevel}/init";
+          NotifyReady = "yes";
+          Hostname = "test-container";
+          ResolvConf = "off";
+          Timezone = "off";
+          LinkJournal = "try-guest";
+        };
+        filesConfig = { ReadOnly = false; };
+        networkConfig = { Private = true; };
+      };
+      systemd.disableUnprivilegedNspawn = false;
+    };
+
+  testScript =
+    ''
+      machine.wait_for_unit("default.target")
+      machine.succeed("find /etc/systemd/nspawn -follow")
+      conf = machine.succeed("cat /etc/systemd/nspawn/test-container.nspawn")
+
+      # Checks types.int in environment
+      assert 'Environment="IN_CONTAINER=1"' in conf
+
+      # Checks practical instances of Bind and BindReadOnly
+      assert (
+          "Bind=/nix/var/nix/gcroots/per-container/test-container:/nix/var/nix/gcroots"
+          in conf
+      )
+      assert (
+          "Bind=/nix/var/nix/profiles/per-container/test-container:/nix/var/nix/profiles"
+          in conf
+      )
+      assert "BindReadOnly=/nix/store:/nix/store:norbind" in conf
+      assert "BindReadOnly=/nix/var/nix/daemon-socket:/nix/var/nix/daemon-socket" in conf
+      assert "BindReadOnly=/nix/var/nix/db" in conf
+
+      # Checks possible formats
+      assert "TemporaryFileSystem=/tmp" in conf
+      assert "TemporaryFileSystem=/var/tmp:mode=777" in conf
+      assert "Inaccessible=/home" in conf
+      assert "VirtualEthernetExtra=veth-host:veth-container" in conf
+      # Fixme: overlayfs won't work on ZFS
+      # assert "OverlayReadOnly=/lib:/usr/lib64:/lib64" in conf
+      # assert "Overlay=+/usr::/usr" in conf
+
+      # Checks filesConfig, networkConfig
+      assert "ReadOnly=false" in conf
+      assert "Private=true" in conf
+
+      machine.succeed(
+          "mkdir -p /var/lib/machines/test-container/{etc,home,srv,tmp,usr,lib} /nix/var/nix/{profiles,gcroots}/per-container/test-container",
+          "chmod 0700 /var/lib/machines /nix/var/nix/{profiles,gcroots}/per-container",
+          "touch /var/lib/machines/test-container/etc/os-release",
+          "machinectl start test-container",
+          "machinectl terminate test-container",
+      )
+    '';
+})
