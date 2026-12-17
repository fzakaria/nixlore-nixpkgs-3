From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/initrd: add `boot.initrd.credentials`
Date: Thu, 17 Dec 2026 12:56:00 +0000
Message-ID: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760/commits/984ffd72f685b3a8ee686ed1523539f99f71ec52
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   5 +
 nixos/modules/system/activation/bootspec.nix  |   4 +-
 nixos/modules/system/boot/initrd-openvpn.nix  |   4 +-
 nixos/modules/system/boot/initrd-ssh.nix      |   2 +-
 nixos/modules/system/boot/kernel.nix          |   8 +-
 nixos/modules/system/boot/stage-1.nix         | 203 +++++++++++++++++-
 .../system/boot/systemd/initrd-secrets.nix    |  90 ++++++--
 7 files changed, 290 insertions(+), 26 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..ad2de837f5f3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,9 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- `boot.initrd.credentials` has been added as a future replacement for `boot.initrd.secrets`.
+  It is backed by `systemd-creds` and allows for encrypting credentials before they are copied to the initrd, though the default configuration continues to use plaintext secrets.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
@@ -108,6 +111,8 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
+- `boot.initrd.secrets` has been marked as deprecated in favor of `boot.initrd.credentials.creds`, but will continue to function as before until 27.11.
+
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 9f8c1da7359f..99efef289a5b 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -14,7 +14,9 @@ let
   children = lib.mapAttrs (
     childName: childConfig: childConfig.configuration.system.build.toplevel
   ) config.specialisation;
-  hasAtLeastOneInitrdSecret = lib.length (lib.attrNames config.boot.initrd.secrets) > 0;
+  hasAtLeastOneInitrdSecret =
+    lib.length (lib.attrNames config.boot.initrd.secrets) > 0
+    || lib.length (lib.attrNames config.boot.initrd.credentials.creds) > 0;
   schemas = {
     v1 = rec {
       filename = "boot.json";
diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index d221a2c85827..2157ea4e133b 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -29,7 +29,7 @@ in
     };
 
     boot.initrd.network.openvpn.configuration = mkOption {
-      type = types.path; # Same type as boot.initrd.secrets
+      type = types.path; # Same type as boot.initrd.credentials.creds
       description = ''
         The configuration file for OpenVPN.
 
@@ -66,7 +66,7 @@ in
       "${pkgs.glibc}/lib/libnss_dns.so.2"
     ];
 
-    boot.initrd.secrets = {
+    boot.initrd.credentials.creds = {
       "/etc/initrd.ovpn" = cfg.configuration;
     };
 
diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index febd93d66f3c..ab0d0434b931 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -230,7 +230,7 @@ in
         Please set 'boot.initrd.systemd.users.root.shell' instead of 'boot.initrd.network.ssh.shell'
       '';
 
-      boot.initrd.secrets = listToAttrs (
+      boot.initrd.credentials.creds = listToAttrs (
         map (path: nameValuePair (initrdKeyPath path) path) cfg.hostKeys
       );
 
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 2fb9f2114c36..2b857735d005 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -416,9 +416,11 @@ in
             ln -s ${initrdPath} $out/initrd
           ''}
 
-          ${optionalString (config.boot.initrd.secrets != { }) ''
-            ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
-          ''}
+          ${optionalString (config.boot.initrd.secrets != { } || config.boot.initrd.credentials.creds != { })
+            ''
+              ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
+            ''
+          }
 
           ln -s ${config.hardware.firmware}/lib/firmware $out/firmware
         '';
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 0bae8f4ccd80..6b8ebf95c64e 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -25,6 +25,7 @@ let
     literalMD
     mapAttrsToList
     mkIf
+    mkRenamedOptionModule
     mkMerge
     mkOption
     mkRemovedOptionModule
@@ -45,8 +46,8 @@ let
   # mounting `/`, like `/` on a loopback).
   fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
 
-  # Script to add secret files to the initrd at bootloader update time
-  initialRamdiskSecretAppender =
+  # Script to add credentials to the initrd at bootloader update time
+  initialRamdiskSecretAppenderLegacy =
     let
       compressorExe = config.system.build.initialRamdisk.compressorExecutableFunction pkgs;
     in
@@ -98,8 +99,79 @@ let
         ${compressorExe} ${lib.escapeShellArgs config.system.build.initialRamdisk.compressorArgs} >> "$1"
     '';
 
-in
+  initialRamdiskSecretAppenderCreds =
+    let
+      compressorExe = config.system.build.initialRamdisk.compressorExecutableFunction pkgs;
+      credentials = config.boot.initrd.credentials;
+      systemdCreds = "${config.boot.initrd.systemd.package}/bin/systemd-creds";
+      keyArg = "--with-key=${if credentials.key == null then "null" else credentials.key}";
+      credentialName = dest: "nixos-initrd-${lib.hashString "sha256" dest}";
+    in
+    pkgs.writeScriptBin "append-initrd-secrets" ''
+      #!${pkgs.bash}/bin/bash -e
+      function usage {
+        echo "USAGE: $0 INITRD_FILE" >&2
+        echo "Appends this configuration's secrets to INITRD_FILE" >&2
+      }
+
+      if [ $# -ne 1 ]; then
+        usage
+        exit 1
+      fi
+
+      if [ "$1"x = "--helpx" ]; then
+        usage
+        exit 0
+      fi
+
+      ${lib.optionalString (credentials.creds == { }) "exit 0"}
+
+      export PATH=${pkgs.coreutils}/bin:${pkgs.cpio}/bin:${pkgs.gzip}/bin:${pkgs.findutils}/bin
+
+      function cleanup {
+        if [ -n "$tmp" -a -d "$tmp" ]; then
+          rm -fR "$tmp"
+        fi
+      }
+      trap cleanup EXIT
+
+      tmp=$(mktemp -d ''${TMPDIR:-/tmp}/initrd-secrets.XXXXXXXXXX)
+
+      ${lib.concatStringsSep "\n" (
+        mapAttrsToList (
+          dest: source:
+          let
+            source' = if source == null then dest else toString source;
+            archiveRel = ".initrd-secrets/${lib.removePrefix "/" dest}";
+            output = ''"$tmp"/${lib.escapeShellArg archiveRel}'';
+          in
+          ''
+            mkdir -p "$(dirname ${output})"
+            ${lib.escapeShellArg systemdCreds} ${
+              lib.escapeShellArgs (
+                credentials.encryptExtraArgs
+                ++ [
+                  keyArg
+                  "--name=${credentialName dest}"
+                ]
+              )
+            } encrypt ${lib.escapeShellArg source'} ${output}
+            chmod ${lib.escapeShellArg "--reference=${source'}"} ${output}
+          ''
+        ) credentials.creds
+      )}
+
+      # mindepth 1 so that we don't change the mode of /
+      (cd "$tmp" && find . -mindepth 1 | xargs touch -amt 197001010000 && find . -mindepth 1 -print0 | sort -z | cpio --quiet -o -H newc -R +0:+0 --reproducible --null) | \
+        ${compressorExe} ${lib.escapeShellArgs config.system.build.initialRamdisk.compressorArgs} >> "$1"
+    '';
 
+  initialRamdiskSecretAppender =
+    if (config.boot.initrd.credentials.creds != { }) then
+      initialRamdiskSecretAppenderCreds
+    else
+      initialRamdiskSecretAppenderLegacy;
+in
 {
   options = {
 
@@ -188,6 +260,8 @@ in
         also for past generations, so if secrets are moved or deleted
         you will also have to garbage collect the generations that
         use those secrets.
+
+        Deprecated as of 27.05 in favor of {option}`boot.initrd.credentials.creds`.
       '';
       example = literalExpression ''
         { "/etc/dropbear/dropbear_rsa_host_key" =
@@ -196,6 +270,79 @@ in
       '';
     };
 
+    boot.initrd.credentials = {
+      creds = mkOption {
+        default = { };
+        type = types.attrsOf (types.nullOr types.path);
+        description = ''
+          Credentials to append to the initrd using {command}`systemd-creds`.
+          The attribute name is the path the credential should have inside the initrd,
+          the value is the path it should be copied from (or null for the same path
+          inside and out).
+
+          By default, credentials are _not_ encrypted. To change this, set
+          {option}`boot.initrd.credentials.key` accordingly.
+
+          Note that `nixos-rebuild switch` will generate the initrd
+          also for past generations, so if credentials are moved or deleted
+          you will also have to garbage collect the generations that
+          use those credentials.
+        '';
+        example = literalExpression ''
+          { "/etc/dropbear/dropbear_rsa_host_key" =
+              ./secret-dropbear-key;
+          }
+        '';
+      };
+
+      key = mkOption {
+        default = null;
+        type = types.nullOr (
+          types.enum [
+            "auto-initrd"
+            "tpm2"
+          ]
+        );
+        description = ''
+          The key type passed to {command}`systemd-creds encrypt --with-key=`.
+          When `null` (the default), `--with-key=null` is used, which does not
+          encrypt the credentials.
+
+          Note: When choosing to encrypt your credentials, it is recommended to thoroughly
+          test the reliability of your encryption, especially when using any of the
+          methods involving a TPM, to ensure your system remains bootable in the event
+          of flaky hardware or other faults. Alternatively, avoid relying on encrypted
+          credentials for required units.
+
+          Also keep in mind that encrypting your credentials may not provide
+          full protection against a particularly sophisticated attacker, as dTPMs may be
+          susceptible to bus sniffing attacks, and fTPMs may be susceptible to other
+          exploits that can compromise their internal state.
+
+          Therefore, it is recommended to avoid including credentials that cannot be
+          easily revoked or distrusted.
+        '';
+      };
+
+      encryptExtraArgs = mkOption {
+        default = [ ];
+        type = types.listOf types.str;
+        description = ''
+          Extra arguments passed to {command}`systemd-creds encrypt`.
+        '';
+        example = literalExpression ''[ "--tpm2-device=auto" ]'';
+      };
+
+      decryptExtraArgs = mkOption {
+        default = [ ];
+        type = types.listOf types.str;
+        description = ''
+          Extra arguments passed to {command}`systemd-creds decrypt`.
+        '';
+        example = literalExpression ''[ "--tpm2-signature=/etc/systemd/tpm2-pcr-signature.json" ]'';
+      };
+    };
+
     boot.initrd.supportedFilesystems = mkOption {
       default = { };
       inherit (options.boot.supportedFilesystems) example type description;
@@ -262,8 +409,58 @@ in
           world-readable in the Nix store!
         '';
       }
+      {
+        assertion =
+          !config.boot.loader.supportsInitrdSecrets
+          -> all (
+            source: builtins.isPath source || (builtins.isString source && hasPrefix builtins.storeDir source)
+          ) (attrValues config.boot.initrd.credentials.creds);
+        message = ''
+          boot.initrd.credentials.creds values must be unquoted paths when
+          using a bootloader that doesn't natively support initrd
+          secrets, e.g.:
+
+            boot.initrd.credentials.creds = {
+              "/etc/secret" = /path/to/secret;
+            };
+
+          Note that this will result in all secrets being stored
+          world-readable in the Nix store!
+        '';
+      }
+      {
+        assertion = config.boot.initrd.credentials.key == "tpm2" -> config.boot.initrd.systemd.tpm2.enable;
+        message = ''
+          You have chosen to encrypt your credentials in `boot.initrd.credentials.creds`
+          using a TPM, but have not enabled TPM2 support using `boot.initrd.systemd.tpm2.enable`.
+
+          Either enable TPM2 support in the initrd, or use plaintext credentials instead.
+        '';
+      }
+      {
+        assertion =
+          (config.boot.initrd.credentials.key != null) -> config.boot.loader.supportsInitrdSecrets;
+        message = ''
+          You're using a bootloader that doesn't natively support initrd secrets,
+          but have chosen to encrypt your secrets.
+
+          Either switch to a bootloader that supports initrd secrets, or set
+          `config.boot.initrd.credentials.key = null`.
+        '';
+      }
+      {
+        assertion = (config.boot.initrd.secrets == { }) || (config.boot.initrd.credentials.creds == { });
+        message = ''
+          Only one of `config.boot.initrd.secrets` or `config.boot.initrd.credentials.creds` may
+          be specified at a time.
+        '';
+      }
     ];
 
+    warnings = lib.optional (config.boot.initrd.secrets != { }) ''
+      The option `boot.initrd.secrets` is deprecated and will be removed in 27.11, please use `boot.initrd.credentials.creds`.
+    '';
+
     system.build = mkMerge [
       {
         inherit
diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
index 2443661fc529..c1d0648eb3af 100644
--- a/nixos/modules/system/boot/systemd/initrd-secrets.nix
+++ b/nixos/modules/system/boot/systemd/initrd-secrets.nix
@@ -5,19 +5,37 @@
   ...
 }:
 
+let
+  credentialName = dest: "nixos-initrd-${lib.hashString "sha256" dest}";
+  archivePath = dest: "/.initrd-secrets/${lib.removePrefix "/" dest}";
+  targetPath = dest: "/${lib.removePrefix "/" dest}";
+in
 {
   config = lib.mkIf config.boot.initrd.enable {
-    # Copy secrets into the initrd if they cannot be appended
+    # Copy credentials into the initrd if they cannot be appended
     boot.initrd.systemd.contents = lib.mkIf (!config.boot.loader.supportsInitrdSecrets) (
-      lib.mapAttrs' (
-        dest: source:
-        lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }
-      ) config.boot.initrd.secrets
+      if (config.boot.initrd.credentials.creds != { }) then
+        (lib.mapAttrs' (
+          dest: source:
+          lib.nameValuePair (archivePath dest) {
+            source = if source == null then dest else source;
+          }
+        ) config.boot.initrd.credentials.creds)
+      else
+        (lib.mapAttrs' (
+          dest: source:
+          lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }
+        ) config.boot.initrd.secrets)
     );
 
-    # Copy secrets to their respective locations
+    # dlopened by systemd-creds, invisible to make-initrd-ng
+    boot.initrd.systemd.storePaths = lib.optional (
+      config.boot.initrd.credentials.creds != { }
+    ) "${pkgs.openssl.out}/lib/libcrypto.so";
+
+    # Copy credentials to their respective locations
     boot.initrd.systemd.services.initrd-nixos-copy-secrets =
-      lib.mkIf (config.boot.initrd.secrets != { })
+      lib.mkIf ((config.boot.initrd.secrets != { }) || (config.boot.initrd.credentials.creds != { }))
         {
           description = "Copy secrets into place";
           # Run as early as possible
@@ -26,19 +44,59 @@
             "cryptsetup-pre.target"
             "shutdown.target"
           ];
+          after =
+            lib.optionals (config.boot.initrd.credentials.key != null && config.boot.initrd.systemd.tpm2.enable)
+              [
+                "systemd-modules-load.service"
+                "tpm2.target"
+              ];
           conflicts = [ "shutdown.target" ];
           unitConfig.DefaultDependencies = false;
+          path =
+            lib.optionals
+              (config.boot.loader.supportsInitrdSecrets && (config.boot.initrd.credentials.creds != { }))
+              [
+                config.boot.initrd.systemd.package
+                pkgs.coreutils
+              ];
 
-          # We write the secrets to /.initrd-secrets and move them because this allows
-          # secrets to be written to /run. If we put the secret directly to /run and
-          # drop this service, we'd mount the /run tmpfs over the secret, making it
+          # We write the credentials to /.initrd-secrets and move them because this allows
+          # credentials to be written to /run. If we put the credential directly to /run and
+          # drop this service, we'd mount the /run tmpfs over the credential, making it
           # invisible in stage 2.
-          script = ''
-            for secret in $(cd /.initrd-secrets; find . -type f -o -type l); do
-              mkdir -p "$(dirname "/$secret")"
-              cp "/.initrd-secrets/$secret" "/$secret"
-            done
-          '';
+          script =
+            if (config.boot.loader.supportsInitrdSecrets && config.boot.initrd.credentials.creds != { }) then
+              lib.concatStringsSep "\n" (
+                lib.mapAttrsToList (
+                  dest: _:
+                  let
+                    archive = archivePath dest;
+                    target = targetPath dest;
+                  in
+                  # bash
+                  ''
+                    mkdir -p "$(dirname ${lib.escapeShellArg target})"
+                    systemd-creds ${
+                      lib.escapeShellArgs (
+                        lib.unique (
+                          (lib.optionals (config.boot.initrd.credentials.key == null) [ "--allow-null" ])
+                          ++ config.boot.initrd.credentials.decryptExtraArgs
+                        )
+                        ++ [ "--name=${credentialName dest}" ]
+                      )
+                    } decrypt ${lib.escapeShellArg archive} ${lib.escapeShellArg target}
+                    chmod ${lib.escapeShellArg "--reference=${archive}"} ${lib.escapeShellArg target}
+                  ''
+                ) config.boot.initrd.credentials.creds
+              )
+            else
+              # bash
+              ''
+                for secret in $(cd /.initrd-secrets; find . -type f -o -type l); do
+                  mkdir -p "$(dirname "/$secret")"
+                  cp "/.initrd-secrets/$secret" "/$secret"
+                done
+              '';
 
           serviceConfig = {
             Type = "oneshot";
