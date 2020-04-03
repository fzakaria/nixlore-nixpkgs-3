From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd-boot: add support for boot counting
Date: Fri, 03 Apr 2020 18:49:36 +0000
Message-ID: <84204.patch.249b061fed0b@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204/commits/249b061fed0b3c072e9166dde2580899dfcd52ec
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 174 ++++++++++++------
 .../boot/loader/systemd-boot/systemd-boot.nix |  18 ++
 nixos/modules/system/boot/systemd.nix         |   4 +
 nixos/tests/systemd-boot.nix                  |   4 +-
 4 files changed, 139 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 65c7b825f855..54a4fd2ab950 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -1,5 +1,6 @@
 #! @python3@/bin/python3 -B
 import argparse
+from dataclasses import dataclass
 import shutil
 import os
 import sys
@@ -16,6 +17,68 @@ import datetime
 import glob
 import os.path
 
+from typing import Optional
+
+# TODO: Explain file entry paths and default ordering issues associated with boot counting
+
+BOOT_ENTRY = """title NixOS{profile}
+version Generation {generation} {description}
+linux {kernel}
+initrd {initrd}
+options {kernel_params}
+"""
+
+
+@dataclass
+class BootEntry:
+    profile: Optional[str]
+    generation: int
+    orig_path: Optional[str] = None
+    bootcounters: Optional[str] = None
+    is_default: bool = False
+
+    @property
+    def path(self) -> str:
+        return "@efiSysMountPoint@/loader/entries/nixos%s-generation%s-%d%s.conf" % (
+            "-" + self.profile if self.profile else "",
+            "-default" if self.is_default else "",
+            self.generation,
+            "+" + self.bootcounters if self.bootcounters else ""
+        )
+
+
+    def write(self, machine_id):
+        kernel = copy_from_profile(self.profile, self.generation, "kernel")
+        initrd = copy_from_profile(self.profile, self.generation, "initrd")
+        try:
+            append_initrd_secrets = profile_path(self.profile, self.generation, "append-initrd-secrets")
+            subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
+        except FileNotFoundError:
+            pass
+
+        generation_dir = os.readlink(system_dir(self.profile, self.generation))
+        tmp_path = self.path + ".tmp"
+        kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+
+        with open("%s/kernel-params" % (generation_dir)) as params_file:
+            kernel_params = kernel_params + params_file.read()
+        with open(tmp_path, 'w') as f:
+            f.write(BOOT_ENTRY.format(profile=" [" + self.profile + "]" if self.profile else "",
+                    generation=self.generation,
+                    kernel=kernel,
+                    initrd=initrd,
+                    kernel_params=kernel_params,
+                    description=describe_generation(generation_dir)))
+
+            if machine_id is not None:
+                f.write("machine-id %s\n" % machine_id)
+        os.rename(tmp_path, self.path)
+
+        # Remove original file if we didn't replace it
+        if (self.orig_path is not None) and (self.path != self.orig_path):
+            os.unlink(self.orig_path)
+
+
 def copy_if_not_exists(source, dest):
     if not os.path.exists(dest):
         shutil.copyfile(source, dest)
@@ -26,13 +89,6 @@ def system_dir(profile, generation):
     else:
         return "/nix/var/nix/profiles/system-%d-link" % (generation)
 
-BOOT_ENTRY = """title NixOS{profile}
-version Generation {generation} {description}
-linux {kernel}
-initrd {initrd}
-options {kernel_params}
-"""
-
 # The boot loader entry for memtest86.
 #
 # TODO: This is hard-coded to use the 64-bit EFI app, but it could probably
@@ -42,14 +98,14 @@ MEMTEST_BOOT_ENTRY = """title MemTest86
 efi /efi/memtest86/BOOTX64.efi
 """
 
-def write_loader_conf(profile, generation):
+def write_loader_conf(profile):
     with open("@efiSysMountPoint@/loader/loader.conf.tmp", 'w') as f:
         if "@timeout@" != "":
             f.write("timeout @timeout@\n")
         if profile:
-            f.write("default nixos-%s-generation-%d.conf\n" % (profile, generation))
+            f.write("default nixos-%s-generation-*\n" % profile)
         else:
-            f.write("default nixos-generation-%d.conf\n" % (generation))
+            f.write("default nixos-generation-*\n")
         if not @editor@:
             f.write("editor 0\n");
         f.write("console-mode @consoleMode@\n");
@@ -87,35 +143,6 @@ def describe_generation(generation_dir):
 
     return description
 
-def write_entry(profile, generation, machine_id):
-    kernel = copy_from_profile(profile, generation, "kernel")
-    initrd = copy_from_profile(profile, generation, "initrd")
-    try:
-        append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
-        subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
-    except FileNotFoundError:
-        pass
-    if profile:
-        entry_file = "@efiSysMountPoint@/loader/entries/nixos-%s-generation-%d.conf" % (profile, generation)
-    else:
-        entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
-    generation_dir = os.readlink(system_dir(profile, generation))
-    tmp_path = "%s.tmp" % (entry_file)
-    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
-
-    with open("%s/kernel-params" % (generation_dir)) as params_file:
-        kernel_params = kernel_params + params_file.read()
-    with open(tmp_path, 'w') as f:
-        f.write(BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
-                    generation=generation,
-                    kernel=kernel,
-                    initrd=initrd,
-                    kernel_params=kernel_params,
-                    description=describe_generation(generation_dir)))
-        if machine_id is not None:
-            f.write("machine-id %s\n" % machine_id)
-    os.rename(tmp_path, entry_file)
-
 def mkdir_p(path):
     try:
         os.makedirs(path)
@@ -134,31 +161,38 @@ def get_generations(profile=None):
     gen_lines = gen_list.split('\n')
     gen_lines.pop()
 
-    configurationLimit = @configurationLimit@
+    configurationLimit = int("@configurationLimit@")
     return [ (profile, int(line.split()[0])) for line in gen_lines ][-configurationLimit:]
 
-def remove_old_entries(gens):
-    rex_profile = re.compile("^@efiSysMountPoint@/loader/entries/nixos-(.*)-generation-.*\.conf$")
-    rex_generation = re.compile("^@efiSysMountPoint@/loader/entries/nixos.*-generation-(.*)\.conf$")
+def remove_old_entries(entries, gens):
+    remaining_entries = []
+    for entry in entries:
+        if (entry.profile, entry.generation) in gens:
+            remaining_entries.append(entry)
+        else:
+            os.unlink(entry.orig_path)
+
     known_paths = []
     for gen in gens:
         known_paths.append(copy_from_profile(*gen, "kernel", True))
         known_paths.append(copy_from_profile(*gen, "initrd", True))
-    for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos*-generation-[1-9]*.conf"):
-        try:
-            if rex_profile.match(path):
-                prof = rex_profile.sub(r"\1", path)
-            else:
-                prof = "system"
-            gen = int(rex_generation.sub(r"\1", path))
-            if not (prof, gen) in gens:
-                os.unlink(path)
-        except ValueError:
-            pass
     for path in glob.iglob("@efiSysMountPoint@/efi/nixos/*"):
         if not path in known_paths and not os.path.isdir(path):
             os.unlink(path)
 
+    return remaining_entries
+
+def append_new_entries(entries, gens):
+    _entries = [ (e.profile, e.generation) for e in entries ]
+    for profile, generation in gens:
+        if (profile, generation) not in _entries:
+            entry = BootEntry(profile, generation)
+            # Set the default number of tries
+            if @countersEnable@:
+                entry.bootcounters = "@countersTries@"
+            entries.append(entry)
+    return entries
+
 def get_profiles():
     if os.path.isdir("/nix/var/nix/profiles/system-profiles/"):
         return [x
@@ -167,6 +201,23 @@ def get_profiles():
     else:
         return []
 
+def get_entries():
+    entries = []
+    for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos*-generation-*.conf"):
+        m = re.match("^@efiSysMountPoint@/loader/entries/nixos-?(.*)?-generation(-default)?-(\d+)\+?(.*)?\.conf$", path)
+        if m is None:
+            continue
+
+        profile, _, generation, bootcounters = m.groups()
+        if not profile:
+            profile = None
+        if not bootcounters:
+            bootcounters = None
+        generation = int(generation)
+
+        entries.append(BootEntry(profile, generation, path, bootcounters))
+    return entries
+
 def main():
     parser = argparse.ArgumentParser(description='Update NixOS-related systemd-boot files')
     parser.add_argument('default_config', metavar='DEFAULT-CONFIG', help='The default NixOS config to boot')
@@ -222,11 +273,16 @@ def main():
     gens = get_generations()
     for profile in get_profiles():
         gens += get_generations(profile)
-    remove_old_entries(gens)
-    for gen in gens:
-        write_entry(*gen, machine_id)
-        if os.readlink(system_dir(*gen)) == args.default_config:
-            write_loader_conf(*gen)
+
+    entries = get_entries()
+    entries = remove_old_entries(entries, gens)
+    entries = append_new_entries(entries, gens)
+
+    for entry in entries:
+        entry.is_default = os.readlink(system_dir(entry.profile, entry.generation)) == args.default_config
+        entry.write(machine_id)
+        if entry.is_default:
+            write_loader_conf(entry.profile)
 
     memtest_entry_file = "@efiSysMountPoint@/loader/entries/memtest86.conf"
     if os.path.exists(memtest_entry_file):
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index f0bd76a3c1d2..6e48bc38ac92 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -24,6 +24,9 @@ let
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
+    countersEnable = if cfg.counters.enable then "True" else "False";
+    countersTries = cfg.counters.tries;
+
     inherit (cfg) consoleMode;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
@@ -45,6 +48,21 @@ in {
       description = "Whether to enable the systemd-boot (formerly gummiboot) EFI boot manager";
     };
 
+    counters = {
+      enable = mkEnableOption "boot counters tracking the boot status of each nixos generation";
+
+      tries = mkOption {
+        default = 3;
+
+        type = types.int;
+
+        description = ''
+          The default number of tries to boot new nixos generations before
+          falling back to a known working generation.
+        '';
+      };
+    };
+
     editor = mkOption {
       default = true;
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 74d6957678f5..64fecb4cf629 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -30,6 +30,7 @@ let
       "timers.target"
       "paths.target"
       "rpcbind.target"
+      "boot-complete.target"
 
       # Rescue mode.
       "rescue.target"
@@ -106,6 +107,9 @@ let
       "systemd-rfkill.service"
       "systemd-rfkill.socket"
 
+      #"systemd-boot-check-no-failures.service"
+      "systemd-bless-boot.service"
+
       # Hibernate / suspend.
       "hibernate.target"
       "suspend.target"
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 7a663dd9b428..dcce7c65baad 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -26,7 +26,7 @@ in
       machine.start()
       machine.wait_for_unit("multi-user.target")
 
-      machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
+      machine.succeed("test -e /boot/loader/entries/nixos-generation-default-1.conf")
 
       # Ensure we actually booted using systemd-boot
       # Magic number is the vendor UUID used by systemd-boot.
@@ -53,7 +53,7 @@ in
       machine.start()
       machine.wait_for_unit("multi-user.target")
 
-      machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
+      machine.succeed("test -e /boot/loader/entries/nixos-generation-default-1.conf")
 
       # Ensure we actually booted using systemd-boot
       # Magic number is the vendor UUID used by systemd-boot.
