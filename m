From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/binfmt: support bpf-backed registrations
Date: Sat, 14 Nov 2026 04:46:24 +0000
Message-ID: <587965.patch.835ec82aca07@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965/commits/835ec82aca071146b391fa440dc9697bf4cb93fc
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.3 lets a binfmt_misc entry be backed by a BPF struct_ops
handler that picks the interpreter per binary [1][2].

boot.binfmt.registrations gains recognitionType = "bpf". The handlers
come from boot.binfmt.bpfHandlers and are registered with bpftool
before systemd-binfmt writes the entries.

[1] https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers
[2] https://lore.kernel.org/linux-fsdevel/20260711-binfmt-misc-bpf-v2-v2-0-d6591ceaf207@gmail.com/

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-fable-5-2)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/system/boot/binfmt.nix          | 197 +++++++++++++++---
 2 files changed, 174 insertions(+), 25 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..181f95ab017a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -115,6 +115,8 @@
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
+- [boot.binfmt.registrations](#opt-boot.binfmt.registrations) accepts `recognitionType = "bpf"` for the bpf-backed binfmt_misc handlers added in Linux 7.3, loaded through [boot.binfmt.bpfHandlers](#opt-boot.binfmt.bpfHandlers).
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 5506dc16bdc4..df754f4de562 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -15,6 +15,12 @@ let
 
   cfg = config.boot.binfmt;
 
+  # Registrations backed by a bpf handler have no interpreter of their own.
+  staticRegistrations = lib.filterAttrs (_: reg: reg.recognitionType != "bpf") cfg.registrations;
+
+  # Where the struct_ops links of bpf handlers are pinned.
+  bpfHandlerPinDir = "/sys/fs/bpf/binfmt_misc";
+
   makeBinfmtLine =
     name:
     {
@@ -26,23 +32,29 @@ let
       openBinary,
       matchCredentials,
       fixBinary,
+      bpfHandler,
       ...
     }:
-    let
-      type = if recognitionType == "magic" then "M" else "E";
-      offset' = toString offset;
-      mask' = toString mask;
-      interpreter = "/run/binfmt/${name}";
-      flags =
-        if !(matchCredentials -> openBinary) then
-          throw "boot.binfmt.registrations.${name}: you can't specify openBinary = false when matchCredentials = true."
-        else
-          optionalString preserveArgvZero "P"
-          + optionalString (openBinary && !matchCredentials) "O"
-          + optionalString matchCredentials "C"
-          + optionalString fixBinary "F";
-    in
-    ":${name}:${type}:${offset'}:${magicOrExtension}:${mask'}:${interpreter}:${flags}";
+    # A bpf entry carries neither offset, magic nor mask, and its handler
+    # picks the invocation flags per exec.
+    if recognitionType == "bpf" then
+      ":${name}:B::::${bpfHandler}:"
+    else
+      let
+        type = if recognitionType == "magic" then "M" else "E";
+        offset' = toString offset;
+        mask' = toString mask;
+        interpreter = "/run/binfmt/${name}";
+        flags =
+          if !(matchCredentials -> openBinary) then
+            throw "boot.binfmt.registrations.${name}: you can't specify openBinary = false when matchCredentials = true."
+          else
+            optionalString preserveArgvZero "P"
+            + optionalString (openBinary && !matchCredentials) "O"
+            + optionalString matchCredentials "C"
+            + optionalString fixBinary "F";
+      in
+      ":${name}:${type}:${offset'}:${magicOrExtension}:${mask'}:${interpreter}:${flags}";
 
   mkInterpreter =
     name:
@@ -79,13 +91,33 @@ in
               options = {
                 recognitionType = mkOption {
                   default = "magic";
-                  description = "Whether to recognize executables by magic number or extension.";
+                  description = ''
+                    Whether to recognize executables by magic number, by
+                    extension, or by a bpf handler (see {option}`bpfHandler`).
+                  '';
                   type = types.enum [
                     "magic"
                     "extension"
+                    "bpf"
                   ];
                 };
 
+                bpfHandler = mkOption {
+                  default = null;
+                  example = "my_handler";
+                  description = ''
+                    Name of the `binfmt_misc_ops` struct_ops handler that
+                    matches executables and selects their interpreter, when
+                    {option}`recognitionType` is `"bpf"`. The handler has to
+                    be loaded through {option}`boot.binfmt.bpfHandlers`.
+                    Requires Linux 7.3 or newer.
+
+                    See the "bpf-backed handlers" section of the kernel docs
+                    for more details.
+                  '';
+                  type = types.nullOr types.str;
+                };
+
                 offset = mkOption {
                   default = null;
                   description = "The byte offset of the magic number used for recognition.";
@@ -93,8 +125,13 @@ in
                 };
 
                 magicOrExtension = mkOption {
-                  description = "The magic number or extension to match on.";
-                  type = types.str;
+                  default = null;
+                  description = ''
+                    The magic number or extension to match on. Required
+                    unless {option}`recognitionType` is `"bpf"`, where it
+                    cannot be set.
+                  '';
+                  type = types.nullOr types.str;
                 };
 
                 mask = mkOption {
@@ -104,14 +141,18 @@ in
                 };
 
                 interpreter = mkOption {
+                  default = null;
                   description = ''
-                    The interpreter to invoke to run the program.
+                    The interpreter to invoke to run the program. Required
+                    unless {option}`recognitionType` is `"bpf"`, where the
+                    handler selects the interpreter and this option cannot
+                    be set.
 
                     Note that the actual registration will point to
                     /run/binfmt/''${name}, so the kernel interpreter length
                     limit doesn't apply.
                   '';
-                  type = types.path;
+                  type = types.nullOr types.path;
                 };
 
                 preserveArgvZero = mkOption {
@@ -186,6 +227,34 @@ in
         );
       };
 
+      bpfHandlers = mkOption {
+        default = { };
+        example = lib.literalExpression ''
+          {
+            my_handler.object = "''${pkgs.my-binfmt-handlers}/lib/bpf/my_handler.bpf.o";
+          }
+        '';
+        description = ''
+          BPF objects holding `binfmt_misc_ops` struct_ops handlers, which
+          registrations with {option}`recognitionType` `"bpf"` refer to by
+          name. Each object is registered with `bpftool struct_ops register`
+          before {command}`systemd-binfmt` writes the registrations.
+          Requires Linux 7.3 or newer with `CONFIG_BINFMT_MISC_BPF`.
+        '';
+        type = types.attrsOf (
+          types.submodule {
+            options.object = mkOption {
+              description = ''
+                Compiled BPF object with one or more `binfmt_misc_ops`
+                struct_ops maps. It has to carry BTF compatible with the
+                running kernel.
+              '';
+              type = types.path;
+            };
+          }
+        );
+      };
+
       emulatedSystems = mkOption {
         default = [ ];
         example = [
@@ -227,10 +296,47 @@ in
   };
 
   config = {
-    assertions = lib.mapAttrsToList (name: reg: {
-      assertion = reg.fixBinary -> !reg.wrapInterpreterInShell;
-      message = "boot.binfmt.registrations.\"${name}\" cannot have fixBinary when the interpreter is invoked through a shell.";
-    }) cfg.registrations;
+    assertions = lib.concatLists (
+      lib.mapAttrsToList (
+        name: reg:
+        let
+          isBpf = reg.recognitionType == "bpf";
+        in
+        [
+          {
+            assertion = reg.fixBinary -> !reg.wrapInterpreterInShell;
+            message = "boot.binfmt.registrations.\"${name}\" cannot have fixBinary when the interpreter is invoked through a shell.";
+          }
+          {
+            assertion = !isBpf -> (reg.magicOrExtension != null && reg.interpreter != null);
+            message = "boot.binfmt.registrations.\"${name}\" needs magicOrExtension and interpreter unless recognitionType is \"bpf\".";
+          }
+          {
+            # The handler does the matching and selects the interpreter.
+            assertion =
+              isBpf
+              -> (
+                reg.magicOrExtension == null && reg.interpreter == null && reg.offset == null && reg.mask == null
+              );
+            message = "boot.binfmt.registrations.\"${name}\": magicOrExtension, interpreter, offset and mask cannot be set when recognitionType is \"bpf\".";
+          }
+          {
+            assertion = isBpf -> reg.bpfHandler != null;
+            message = "boot.binfmt.registrations.\"${name}\" needs bpfHandler when recognitionType is \"bpf\".";
+          }
+          {
+            assertion = !isBpf -> reg.bpfHandler == null;
+            message = "boot.binfmt.registrations.\"${name}\": bpfHandler can only be set when recognitionType is \"bpf\".";
+          }
+          {
+            # The handler decides these per exec with bpf_binprm_set_flags().
+            assertion =
+              isBpf -> !(reg.preserveArgvZero || reg.openBinary || reg.matchCredentials || reg.fixBinary);
+            message = "boot.binfmt.registrations.\"${name}\": preserveArgvZero, openBinary, matchCredentials and fixBinary are chosen by the bpf handler and cannot be set.";
+          }
+        ]
+      ) cfg.registrations
+    );
 
     boot.binfmt.registrations = builtins.listToAttrs (
       map (
@@ -297,7 +403,7 @@ in
           "d /run/binfmt 0755 -"
         ]
         ++ lib.mapAttrsToList (name: interpreter: "L+ /run/binfmt/${name} - - - - ${interpreter}") (
-          lib.mapAttrs mkInterpreter config.boot.binfmt.registrations
+          lib.mapAttrs mkInterpreter staticRegistrations
         );
       }
 
@@ -310,6 +416,47 @@ in
         services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" ];
         services.systemd-binfmt.restartTriggers = [ (builtins.toJSON config.boot.binfmt.registrations) ];
       })
+
+      (lib.mkIf (cfg.bpfHandlers != { }) {
+        # Register the struct_ops handlers before systemd-binfmt writes the
+        # 'B' entries naming them. requiredBy makes systemd-binfmt Require
+        # this unit, so restarting it for a new object also restarts
+        # systemd-binfmt, which re-creates the entries against the new
+        # handlers.
+        services.binfmt-bpf-handlers = {
+          description = "Register BPF binfmt_misc handlers";
+          documentation = [
+            "https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers"
+          ];
+          before = [
+            "systemd-binfmt.service"
+            "shutdown.target"
+          ];
+          requiredBy = [ "systemd-binfmt.service" ];
+          conflicts = [ "shutdown.target" ];
+          unitConfig.DefaultDependencies = false;
+
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            # Unpinning a handler's link unregisters its name; entries that
+            # already use it keep it alive until they are removed.
+            ExecStop = "${pkgs.coreutils}/bin/rm -rf ${bpfHandlerPinDir}";
+          };
+
+          script = ''
+            # Drop links pinned by an earlier run so the names are free.
+            rm -rf ${bpfHandlerPinDir}
+            mkdir -p ${bpfHandlerPinDir}
+          ''
+          + lib.concatStrings (
+            lib.mapAttrsToList (name: handler: ''
+              mkdir -p ${bpfHandlerPinDir}/${name}
+              ${lib.getExe' pkgs.bpftools "bpftool"} struct_ops register ${handler.object} ${bpfHandlerPinDir}/${name}
+            '') cfg.bpfHandlers
+          );
+        };
+      })
     ];
   };
 }
