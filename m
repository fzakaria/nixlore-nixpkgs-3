From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/run-qemu: use a json config
Date: Fri, 01 Jan 2027 21:44:44 +0000
Message-ID: <610311.patch.386ab7859c7c@nixpkgs.nixlore.dev>
In-Reply-To: <610311@nixpkgs.nixlore.dev>
References: <610311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610311/commits/386ab7859c7c76ffc220063c1aba7311f3ac33e4
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of parsing the cmdline for the run script, provide all args in a
JSON config which is much ore ergonomic to assemble in Nix.

Notably, this means we must slightly adjust how we handle environment
variables. The run script now expands environment variables in the
source of sharedDirectories and in the QEMU cmdline. This means that we
cannot pass bash constructs directly to the script and also cannot
quote the env variables.
---
 nixos/modules/virtualisation/qemu-vm.nix      | 134 +++++++--------
 .../virtualisation/run-qemu/package.nix       |   3 +
 .../run-qemu/run_qemu/__init__.py             | 154 +++++++++---------
 3 files changed, 144 insertions(+), 147 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..68b87b504e9f 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -33,6 +33,42 @@ let
     inherit qemu;
   };
 
+  runScriptSettings = {
+    sharedDirectories = lib.optionalAttrs needsVirtiofs (
+      lib.mapAttrsToList (tag: share: {
+        inherit tag;
+        inherit (share) source cache;
+        flag =
+          if !share.writable then
+            "readonly"
+          else if share.writeback then
+            "writeback"
+          else
+            "readwrite";
+      }) cfg.sharedDirectories
+    );
+    emptyDiskImages = lib.map ({ size, ... }: size) cfg.emptyDiskImages;
+    forceAccel = cfg.qemu.forceAccel;
+    qemuArgs = [
+      (qemu-common.qemuBinaryWith {
+        qemuPkg = qemu;
+        forceAccel = cfg.qemu.forceAccel;
+      })
+      "-name ${config.system.name}"
+      "-m ${toString config.virtualisation.memorySize}"
+      "-smp ${toString config.virtualisation.cores}"
+      "-device virtio-rng-pci"
+    ]
+    ++ config.virtualisation.qemu.networkingOptions
+    ++ (imap1 driveCmdline config.virtualisation.qemu.drives)
+    ++ config.virtualisation.qemu.options
+    ++ [
+      "$QEMU_OPTS"
+    ];
+  };
+
+  runScriptSettingsFile = pkgs.writeText "vm-settings.json" (builtins.toJSON runScriptSettings);
+
   driveOptions =
     { ... }:
     {
@@ -111,7 +147,11 @@ let
     in
     "-drive ${driveOpts} ${device}";
 
-  drivesCmdLine = drives: concatStringsSep "\\\n    " (imap1 driveCmdline drives);
+  alphaNumericChars = lowerChars ++ upperChars ++ (map toString (range 0 9));
+  # Replace all non-alphanumeric characters with underscores
+  sanitizeShellIdent =
+    s:
+    concatMapStrings (c: if builtins.elem c alphaNumericChars then c else "_") (stringToCharacters s);
 
   # Shell script to start the VM.
   startVM = ''
@@ -133,7 +173,7 @@ let
       rm "$temp"
     }
 
-    NIX_DISK_IMAGE=$(readlink -f "''${NIX_DISK_IMAGE:-${toString config.virtualisation.diskImage}}") || test -z "$NIX_DISK_IMAGE"
+    export NIX_DISK_IMAGE=$(readlink -f "''${NIX_DISK_IMAGE:-${toString config.virtualisation.diskImage}}") || test -z "$NIX_DISK_IMAGE"
 
     if test -n "$NIX_DISK_IMAGE" && ! test -e "$NIX_DISK_IMAGE"; then
         echo "Disk image does not exist, creating the virtualisation disk image..."
@@ -173,7 +213,7 @@ let
 
     # Create a directory for storing temporary data of the running VM.
     if [ -z "$TMPDIR" ] || [ -z "$USE_TMPDIR" ]; then
-        TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
+        export TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
     fi
 
     ${lib.optionalString (cfg.useNixStoreImage) ''
@@ -190,7 +230,7 @@ let
           }
         }/store-paths";
         label = nixStoreFilesystemLabel;
-        destination = ''"$TMPDIR"/store.img'';
+        destination = "$TMPDIR/store.img";
       }}
       echo "Created Nix store image."
     ''}
@@ -198,6 +238,8 @@ let
     # Create a directory for exchanging data with the VM.
     mkdir -p "$TMPDIR/xchg"
 
+    export SHARED_DIR=$(readlink -f "''${SHARED_DIR:-$TMPDIR/xchg}")
+
     ${lib.optionalString cfg.useHostCerts ''
       mkdir -p "$TMPDIR/certs"
       if [ -e "$NIX_SSL_CERT_FILE" ]; then
@@ -213,7 +255,7 @@ let
       # no guard against `useBootLoader`.  Examples:
       # - testing PXE boot or other EFI applications
       # - directbooting LinuxBoot, which `kexec()s` into a UEFI environment that can boot e.g. Windows
-      NIX_EFI_VARS=$(readlink -f "''${NIX_EFI_VARS:-${config.system.name}-efi-vars.fd}")
+      export NIX_EFI_VARS=$(readlink -f "''${NIX_EFI_VARS:-${config.system.name}-efi-vars.fd}")
       # VM needs writable EFI vars
       if ! test -e "$NIX_EFI_VARS"; then
       ${
@@ -230,7 +272,7 @@ let
     ''}
 
     ${lib.optionalString cfg.tpm.enable ''
-      NIX_SWTPM_DIR=$(readlink -f "''${NIX_SWTPM_DIR:-${config.system.name}-swtpm}")
+      export NIX_SWTPM_DIR=$(readlink -f "''${NIX_SWTPM_DIR:-${config.system.name}-swtpm}")
       mkdir -p "$NIX_SWTPM_DIR"
       ${lib.getExe cfg.tpm.package} \
         socket \
@@ -289,50 +331,17 @@ let
       fdflags -s-cloexec ''${waitingswtpm[1]}
     ''}
 
+    # Before passing these to the run script, expand them.
+    export QEMU_OPTS=$($QEMU_OPTS)
+
+    ${lib.optionalString cfg.directBoot.enable ''
+      export QEMU_KERNEL=$(readlink -f "''${NIXPKGS_QEMU_KERNEL_${sanitizeShellIdent config.system.name}:-${config.system.build.toplevel}/kernel}")
+    ''}
+
     cd "$TMPDIR"
 
     # Start QEMU.
-    exec ${lib.getExe runScript} ${lib.optionalString cfg.qemu.forceAccel "--force-accel"} \
-      ${lib.optionalString needsVirtiofs ''
-        --virtiofs-paths ${
-          lib.concatStringsSep " " (
-            lib.mapAttrsToList (
-              tag: share:
-              "${tag}:${share.source}:${share.cache}:${
-                if !share.writable then
-                  "readonly"
-                else if share.writeback then
-                  "writeback"
-                else
-                  "readwrite"
-              }"
-            ) cfg.sharedDirectories
-          )
-        } \
-      ''} \
-      ${
-        lib.optionalString (cfg.emptyDiskImages != [ ]) ''
-          --empty-disk-images ${
-            lib.concatMapStringsSep " " ({ size, ... }: toString size) cfg.emptyDiskImages
-          } \
-        ''
-      } \
-      -- \
-      ${
-        qemu-common.qemuBinaryWith {
-          qemuPkg = qemu;
-          forceAccel = cfg.qemu.forceAccel;
-        }
-      } \
-        -name ${config.system.name} \
-        -m ${toString config.virtualisation.memorySize} \
-        -smp ${toString config.virtualisation.cores} \
-        -device virtio-rng-pci \
-        ${concatStringsSep " " config.virtualisation.qemu.networkingOptions} \
-        ${drivesCmdLine config.virtualisation.qemu.drives} \
-        ${concatStringsSep " \\\n    " config.virtualisation.qemu.options} \
-        $QEMU_OPTS \
-        "$@"
+    exec ${lib.getExe runScript} ${runScriptSettingsFile} "$@"
   '';
 
   inherit
@@ -1239,17 +1248,17 @@ in
         cache = mkIf useVirtiofs "always";
       };
       xchg = {
-        source = ''"$TMPDIR"/xchg'';
+        source = "$TMPDIR/xchg";
         target = "/tmp/xchg";
         writable = true;
       };
       shared = {
-        source = ''"''${SHARED_DIR:-$TMPDIR/xchg}"'';
+        source = "$SHARED_DIR";
         target = "/tmp/shared";
         writable = true;
       };
       certs = mkIf cfg.useHostCerts {
-        source = ''"$TMPDIR"/certs'';
+        source = "$TMPDIR/certs";
         target = "/etc/ssl/certs";
       };
     };
@@ -1312,20 +1321,11 @@ in
             ]
         ) cfg.sharedDirectories
       ))
-      (
-        let
-          alphaNumericChars = lowerChars ++ upperChars ++ (map toString (range 0 9));
-          # Replace all non-alphanumeric characters with underscores
-          sanitizeShellIdent =
-            s:
-            concatMapStrings (c: if builtins.elem c alphaNumericChars then c else "_") (stringToCharacters s);
-        in
-        mkIf cfg.directBoot.enable [
-          "-kernel \${NIXPKGS_QEMU_KERNEL_${sanitizeShellIdent config.system.name}:-${config.system.build.toplevel}/kernel}"
-          "-initrd ${cfg.directBoot.initrd}"
-          ''-append "$(cat ${config.system.build.toplevel}/kernel-params) init=${config.system.build.toplevel}/init${regInfoParam} ${consoles} $QEMU_KERNEL_PARAMS"''
-        ]
-      )
+      (mkIf cfg.directBoot.enable [
+        "-kernel $QEMU_KERNEL"
+        "-initrd ${cfg.directBoot.initrd}"
+        ''-append "${lib.concatStringsSep " " config.boot.kernelParams} init=${config.system.build.toplevel}/init${regInfoParam} ${consoles} $QEMU_KERNEL_PARAMS"''
+      ])
       (mkIf cfg.useEFIBoot [
         "-drive if=pflash,format=raw,unit=0,readonly=on,file=${cfg.efi.firmware}"
         "-drive if=pflash,format=raw,unit=1,readonly=off,file=$NIX_EFI_VARS"
@@ -1337,7 +1337,7 @@ in
         "-nographic"
       ])
       (mkIf (cfg.tpm.enable) [
-        "-chardev socket,id=chrtpm,path=\"$NIX_SWTPM_DIR\"/socket.ctrl"
+        "-chardev socket,id=chrtpm,path=$NIX_SWTPM_DIR/socket.ctrl"
         "-tpmdev emulator,id=tpm_dev_0,chardev=chrtpm"
         "-device ${cfg.tpm.deviceModel},tpmdev=tpm_dev_0"
       ])
@@ -1361,7 +1361,7 @@ in
       (mkIf (cfg.diskImage != null) [
         {
           name = "root";
-          file = ''"$NIX_DISK_IMAGE"'';
+          file = "$NIX_DISK_IMAGE";
           driveExtraOpts.cache = "writeback";
           driveExtraOpts.werror = "report";
           deviceExtraOpts.bootindex = "1";
@@ -1371,7 +1371,7 @@ in
       (mkIf cfg.useNixStoreImage [
         {
           name = "nix-store";
-          file = ''"$TMPDIR"/store.img'';
+          file = "$TMPDIR/store.img";
           deviceExtraOpts.bootindex = "2";
           driveExtraOpts.format = "raw";
         }
diff --git a/nixos/modules/virtualisation/run-qemu/package.nix b/nixos/modules/virtualisation/run-qemu/package.nix
index a2fd7471a167..f26f488d546e 100644
--- a/nixos/modules/virtualisation/run-qemu/package.nix
+++ b/nixos/modules/virtualisation/run-qemu/package.nix
@@ -5,6 +5,7 @@
   virtiofsd,
   ruff,
   setuptools,
+  pydantic,
   ty,
   makeBinaryWrapper,
   darwin,
@@ -30,6 +31,8 @@ buildPythonApplication {
     ty
   ];
 
+  dependencies = [ pydantic ];
+
   checkPhase = ''
     echo -e "\x1b[32m## run ty\x1b[0m"
     ty check --error-on-warning run_qemu
diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
index 5d3242010958..583cffc984d9 100644
--- a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
@@ -2,21 +2,71 @@ import argparse
 import asyncio
 import logging
 import os
+import shlex
 import signal
 import subprocess
+from collections import defaultdict
 from contextlib import AsyncExitStack, asynccontextmanager
-from dataclasses import dataclass
 from pathlib import Path
+from string import Template
 from sys import exit, platform
 
+from pydantic import BaseModel, ConfigDict, Field, ValidationError
+from pydantic.alias_generators import to_camel
+
 logger = logging.getLogger(__name__)
 
 
+class CamelCaseModel(BaseModel):
+    model_config = ConfigDict(
+        alias_generator=to_camel,
+        populate_by_name=True,
+    )
+
+
+class SharedDirectory(CamelCaseModel):
+    tag: str
+    source: Path
+    cache: str
+    flag: str
+
+
+class Settings(CamelCaseModel):
+    shared_directories: list[SharedDirectory]
+    qemu_args: list[str]
+    force_accel: bool
+    empty_disk_images: list[int]
+    virtiofs_dir: Path = Field(default=Path("virtiofsd"))
+
+
+def extract_arguments() -> Settings:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("settings", help="JSON settings for this script")
+
+    # The injected QEMU args don't come from the JSON settings but are passed
+    # by the test script.
+    args, injected_qemu_args = parser.parse_known_args()
+
+    try:
+        settings = Settings.model_validate_json(Path(args.settings).read_bytes())
+    except ValidationError as e:
+        fatal_error(str(e))
+
+    settings.qemu_args += injected_qemu_args
+
+    return settings
+
+
 def fatal_error(msg: str):
     logger.error(msg)
     exit(1)
 
 
+def expand_shell_var(s: str | Path) -> str:
+    """Explain a shell variable (e.g. $VAR) from the environment."""
+    return Template(str(s)).substitute(defaultdict(str, os.environ))
+
+
 async def create_empty_disk_image(target: Path, size: int):
     loop = asyncio.get_running_loop()
     if not await loop.run_in_executor(None, lambda: target.exists()):
@@ -36,16 +86,20 @@ async def create_empty_disk_image(target: Path, size: int):
 
 
 @asynccontextmanager
-async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag: str):
-    socket_path = virtiofs_dir / tag
+async def virtiofsd(virtiofs_dir: Path, shared_directory: SharedDirectory):
+    socket_path = virtiofs_dir / shared_directory.tag
     proc = await asyncio.create_subprocess_exec(
         "virtiofsd",
         f"--socket-path={socket_path}",
-        f"--shared-dir={source.resolve()}",
-        *([] if flag == "readwrite" else [f"--{flag}"]),
+        f"--shared-dir={expand_shell_var(shared_directory.source)}",
+        *(
+            []
+            if shared_directory.flag == "readwrite"
+            else [f"--{shared_directory.flag}"]
+        ),
         "--sandbox=none",
         "--seccomp=none",
-        f"--cache={cache}",
+        f"--cache={shared_directory.cache}",
         "--no-announce-submounts",
         "--translate-uid=host:65534:0:1",
         "--translate-gid=host:65534:0:1",
@@ -55,7 +109,9 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
         loop = asyncio.get_running_loop()
         while not await loop.run_in_executor(None, lambda: socket_path.exists()):
             if proc.returncode is not None:
-                fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
+                fatal_error(
+                    f"virtiofsd process for '{shared_directory.tag}' failed to start. Aborting."
+                )
             await asyncio.sleep(1)
 
         yield
@@ -68,7 +124,7 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
             pass
         except TimeoutError:
             logger.warning(
-                f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
+                f"virtiofsd process for '{shared_directory.tag}' still running after SIGTERM. Killing."
             )
             proc.kill()
             await proc.communicate()
@@ -110,74 +166,6 @@ async def assert_accelerator_available():
         )
 
 
-@dataclass
-class Settings:
-    virtiofsds: list[tuple[str, Path, str, str]]
-    qemu_args: list[str]
-    force_accel: bool
-    empty_disk_images: list[int]
-    virtiofs_dir: Path
-
-
-def extract_arguments() -> Settings:
-    parser = argparse.ArgumentParser()
-    parser.add_argument(
-        "--virtiofs-paths",
-        nargs="+",
-        default=[],
-        help="Paths to be exposed with virtiofsd in the format 'tag:source:cache:mode'",
-    )
-    parser.add_argument(
-        "--force-accel",
-        action="store_true",
-        help="Whether it's intended to run with an accelerator.",
-    )
-    parser.add_argument(
-        "--empty-disk-images",
-        nargs="+",
-        type=int,
-        default=[],
-        help="Empty disk images to create. Each value is the size in MiB.",
-    )
-    parser.add_argument(
-        "--virtiofs-dir",
-        type=Path,
-        default=Path("virtiofsd"),
-        help="State dir where socket of each virtiofsd instance is saved. Assumed to be inside the TMPDIR and thus not cleaned up on its own.",
-    )
-
-    args, qemu_args = parser.parse_known_args()
-    if not qemu_args:
-        logger.warning("No command to run specified, exiting")
-        exit(0)
-
-    if qemu_args[0] != "--":
-        fatal_error(
-            "Usage error: expected command to run separated with '--' from the args passed to this program!"
-        )
-    qemu_args.pop(0)
-    if not qemu_args:
-        logger.warning("No command to run specified, exiting")
-        exit(0)
-
-    defs = []
-    for defin in args.virtiofs_paths:
-        inner = defin.split(":")
-        if len(inner) != 4:
-            fatal_error(
-                f"--virtiofs-paths definition '{defin}' doesn't have four params separated by ':'!"
-            )
-        defs.append((inner[0], Path(inner[1]), inner[2], inner[3]))
-
-    return Settings(
-        virtiofsds=defs,
-        qemu_args=qemu_args,
-        force_accel=args.force_accel,
-        empty_disk_images=args.empty_disk_images,
-        virtiofs_dir=args.virtiofs_dir,
-    )
-
-
 async def amain():
     logging.basicConfig(format="%(levelname)s: %(funcName)s: %(message)s")
     settings = extract_arguments()
@@ -185,7 +173,7 @@ async def amain():
     if settings.force_accel:
         await assert_accelerator_available()
 
-    if settings.virtiofsds:
+    if settings.shared_directories:
         if platform != "linux":
             fatal_error(
                 "virtiofsd is only supported on Linux! Use 9pfs with this wrapper on other platforms!"
@@ -202,15 +190,21 @@ async def amain():
                 ),
                 *(
                     virtiofsds.enter_async_context(
-                        virtiofsd(settings.virtiofs_dir, *defin)
+                        virtiofsd(settings.virtiofs_dir, shared_directory)
                     )
-                    for defin in settings.virtiofsds
+                    for shared_directory in settings.shared_directories
                 ),
             )
         )
 
         proc = await asyncio.create_subprocess_exec(
-            *settings.qemu_args, close_fds=False
+            *[
+                templated
+                for line in settings.qemu_args
+                for arg in shlex.split(line)
+                if (templated := expand_shell_var(arg))
+            ],
+            close_fds=False,
         )
         loop = asyncio.get_running_loop()
         loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
