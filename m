From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/initrd: use `systemd-creds` for secrets management
Date: Thu, 17 Dec 2026 12:56:00 +0000
Message-ID: <603760.patch.e7a5170cc628@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760/commits/e7a5170cc6288808fb661fa295093175db6d9123
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   4 +
 nixos/modules/system/activation/bootspec.nix  |   2 +-
 nixos/modules/system/boot/initrd-openvpn.nix  |   4 +-
 nixos/modules/system/boot/initrd-ssh.nix      |   2 +-
 nixos/modules/system/boot/kernel.nix          |   2 +-
 nixos/modules/system/boot/stage-1.nix         | 130 ++++++++++++++----
 .../system/boot/systemd/initrd-secrets.nix    |  69 ++++++++--
 7 files changed, 167 insertions(+), 46 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..9983c4236016 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- `boot.initrd.credentials` has been added as a replacement for `boot.initrd.secrets`. It is backed by `systemd-creds` and allows for encrypting credentials before they are copied to the initrd, though the default configuration continues to use plaintext secrets.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
@@ -36,6 +38,8 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `boot.initrd.secrets` no longer supports secrets that are larger than 1 MB in size. If you need to copy large files to the initrd, and their contents aren't confidential, prefer another option such as `boot.initrd.systemd.contents`, or split your files into multiple parts.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 9f8c1da7359f..f5176343b440 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -14,7 +14,7 @@ let
   children = lib.mapAttrs (
     childName: childConfig: childConfig.configuration.system.build.toplevel
   ) config.specialisation;
-  hasAtLeastOneInitrdSecret = lib.length (lib.attrNames config.boot.initrd.secrets) > 0;
+  hasAtLeastOneInitrdSecret = lib.length (lib.attrNames config.boot.initrd.credentials.creds) > 0;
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
index 2fb9f2114c36..b939afa81ffd 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -416,7 +416,7 @@ in
             ln -s ${initrdPath} $out/initrd
           ''}
 
-          ${optionalString (config.boot.initrd.secrets != { }) ''
+          ${optionalString (config.boot.initrd.credentials.creds != { }) ''
             ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
           ''}
 
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 0bae8f4ccd80..a6c899864e68 100644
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
@@ -45,10 +46,14 @@ let
   # mounting `/`, like `/` on a loopback).
   fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
 
-  # Script to add secret files to the initrd at bootloader update time
+  # Script to add credentials to the initrd at bootloader update time
   initialRamdiskSecretAppender =
     let
       compressorExe = config.system.build.initialRamdisk.compressorExecutableFunction pkgs;
+      credentials = config.boot.initrd.credentials;
+      systemdCreds = "${config.boot.initrd.systemd.package}/bin/systemd-creds";
+      keyArg = "--with-key=${if credentials.key == null then "null" else credentials.key}";
+      credentialName = dest: "nixos-initrd-${lib.hashString "sha256" dest}";
     in
     pkgs.writeScriptBin "append-initrd-secrets" ''
       #!${pkgs.bash}/bin/bash -e
@@ -67,7 +72,7 @@ let
         exit 0
       fi
 
-      ${lib.optionalString (config.boot.initrd.secrets == { }) "exit 0"}
+      ${lib.optionalString (credentials.creds == { }) "exit 0"}
 
       export PATH=${pkgs.coreutils}/bin:${pkgs.cpio}/bin:${pkgs.gzip}/bin:${pkgs.findutils}/bin
 
@@ -85,12 +90,23 @@ let
           dest: source:
           let
             source' = if source == null then dest else toString source;
+            archiveRel = ".initrd-secrets/${lib.removePrefix "/" dest}";
+            output = ''"$tmp"/${lib.escapeShellArg archiveRel}'';
           in
           ''
-            mkdir -p $(dirname "$tmp/.initrd-secrets/${dest}")
-            cp -a ${source'} "$tmp/.initrd-secrets/${dest}"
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
           ''
-        ) config.boot.initrd.secrets
+        ) credentials.creds
       )}
 
       # mindepth 1 so that we don't change the mode of /
@@ -175,25 +191,73 @@ in
       description = "Arguments to pass to the compressor for the initrd image, or null to use the compressor's defaults.";
     };
 
-    boot.initrd.secrets = mkOption {
-      default = { };
-      type = types.attrsOf (types.nullOr types.path);
-      description = ''
-        Secrets to append to the initrd. The attribute name is the
-        path the secret should have inside the initrd, the value
-        is the path it should be copied from (or null for the same
-        path inside and out).
-
-        Note that `nixos-rebuild switch` will generate the initrd
-        also for past generations, so if secrets are moved or deleted
-        you will also have to garbage collect the generations that
-        use those secrets.
-      '';
-      example = literalExpression ''
-        { "/etc/dropbear/dropbear_rsa_host_key" =
-            ./secret-dropbear-key;
-        }
-      '';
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
+        type = types.nullOr types.str;
+        description = ''
+          The key type passed to {command}`systemd-creds encrypt --with-key=`.
+          When `null` (the default), `--with-key=null` is used, which does not
+          encrypt the credentials. See {manpage}`systemd-creds(1)` for the
+          available key types.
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
     };
 
     boot.initrd.supportedFilesystems = mkOption {
@@ -248,13 +312,13 @@ in
           !config.boot.loader.supportsInitrdSecrets
           -> all (
             source: builtins.isPath source || (builtins.isString source && hasPrefix builtins.storeDir source)
-          ) (attrValues config.boot.initrd.secrets);
+          ) (attrValues config.boot.initrd.credentials.creds);
         message = ''
-          boot.initrd.secrets values must be unquoted paths when
+          boot.initrd.credentials.creds values must be unquoted paths when
           using a bootloader that doesn't natively support initrd
           secrets, e.g.:
 
-            boot.initrd.secrets = {
+            boot.initrd.credentials.creds = {
               "/etc/secret" = /path/to/secret;
             };
 
@@ -262,6 +326,17 @@ in
           world-readable in the Nix store!
         '';
       }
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
     ];
 
     system.build = mkMerge [
@@ -282,6 +357,7 @@ in
   };
 
   imports = [
+    (mkRenamedOptionModule [ "boot" "initrd" "secrets" ] [ "boot" "initrd" "credentials" "creds" ])
     (mkRemovedOptionModule [ "boot" "initrd" "extraFiles" ] "Scripted stage 1 has been removed.")
     (mkRemovedOptionModule [ "boot" "initrd" "verbose" ] "Scripted stage 1 has been removed.")
     (mkRemovedOptionModule [ "boot" "initrd" "stage1Greeting" ] "Scripted stage 1 has been removed.")
diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
index 2443661fc529..f3ea11a0eec3 100644
--- a/nixos/modules/system/boot/systemd/initrd-secrets.nix
+++ b/nixos/modules/system/boot/systemd/initrd-secrets.nix
@@ -5,19 +5,52 @@
   ...
 }:
 
+let
+  systemdCreds = "${config.boot.initrd.systemd.package}/bin/systemd-creds";
+  credentialName = dest: "nixos-initrd-${lib.hashString "sha256" dest}";
+  archivePath = dest: "/.initrd-secrets/${lib.removePrefix "/" dest}";
+  targetPath = dest: "/${lib.removePrefix "/" dest}";
+
+  decryptCredentials = lib.concatStringsSep "\n" (
+    lib.mapAttrsToList (
+      dest: _:
+      let
+        archive = archivePath dest;
+        target = targetPath dest;
+      in
+      ''
+        if [ -e ${lib.escapeShellArg archive} ]; then
+          mkdir -p "$(dirname ${lib.escapeShellArg target})"
+          ${lib.escapeShellArg systemdCreds} ${
+            lib.escapeShellArgs (
+              config.boot.initrd.credentials.decryptExtraArgs ++ [ "--name=${credentialName dest}" ]
+            )
+          } decrypt ${lib.escapeShellArg archive} ${lib.escapeShellArg target}
+          chmod ${lib.escapeShellArg "--reference=${archive}"} ${lib.escapeShellArg target}
+        fi
+      ''
+    ) config.boot.initrd.credentials.creds
+  );
+in
 {
   config = lib.mkIf config.boot.initrd.enable {
-    # Copy secrets into the initrd if they cannot be appended
+    # Copy credentials into the initrd if they cannot be appended
     boot.initrd.systemd.contents = lib.mkIf (!config.boot.loader.supportsInitrdSecrets) (
       lib.mapAttrs' (
         dest: source:
-        lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }
-      ) config.boot.initrd.secrets
+        lib.nameValuePair (archivePath dest) {
+          source = if source == null then dest else source;
+        }
+      ) config.boot.initrd.credentials.creds
     );
+    # dlopened by systemd-creds, invisible to make-initrd-ng
+    boot.initrd.systemd.storePaths = lib.optional (
+      config.boot.initrd.credentials.creds != { }
+    ) "${pkgs.openssl.out}/lib/libcrypto.so.3";
 
-    # Copy secrets to their respective locations
+    # Copy credentials to their respective locations
     boot.initrd.systemd.services.initrd-nixos-copy-secrets =
-      lib.mkIf (config.boot.initrd.secrets != { })
+      lib.mkIf (config.boot.initrd.credentials.creds != { })
         {
           description = "Copy secrets into place";
           # Run as early as possible
@@ -29,16 +62,24 @@
           conflicts = [ "shutdown.target" ];
           unitConfig.DefaultDependencies = false;
 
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
+            if config.boot.loader.supportsInitrdSecrets then
+              ''
+                export PATH=/bin:/sbin
+                ${decryptCredentials}
+              ''
+            else
+              ''
+                export PATH=/bin:/sbin
+                for secret in $(cd /.initrd-secrets; find . -type f -o -type l); do
+                  mkdir -p "$(dirname "/$secret")"
+                  cp "/.initrd-secrets/$secret" "/$secret"
+                done
+              '';
 
           serviceConfig = {
             Type = "oneshot";
