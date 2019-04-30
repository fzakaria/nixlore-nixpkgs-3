From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/xen-dom0: Add EFI booting support
Date: Tue, 30 Apr 2019 12:59:52 +0000
Message-ID: <60485.patch.19a912112142@nixpkgs.nixlore.dev>
In-Reply-To: <60485@nixpkgs.nixlore.dev>
References: <60485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60485/commits/19a912112142dc241f5e5265315e8212fd8f9975
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/grub/install-grub.pl   |  75 ++++++++++--
 .../systemd-boot/systemd-boot-builder.py      | 115 +++++++++++++-----
 nixos/modules/virtualisation/xen-dom0.nix     |  36 ++++--
 3 files changed, 176 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index a09c5dc47618..00653e993913 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -342,31 +342,50 @@ mkpath("$bootPath/kernels", 0, 0755) if $copyKernels;
 sub copyToKernelsDir {
     my ($path) = @_;
     return $grubStore->path . substr($path, length("/nix/store")) unless $copyKernels;
-    $path =~ /\/nix\/store\/(.*)/ or die;
-    my $name = $1; $name =~ s/\//-/g;
+    my $name = copyStoreFileToBootSubdir($path, "kernels");
     my $dst = "$bootPath/kernels/$name";
+    $copied{$dst} = 1;
+    return ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/kernels/$name";
+}
+
+sub copyStoreFileToBootSubdir {
+    my ($storePath, $dstDir) = @_;
+    $storePath =~ /\/nix\/store\/(.*)/ or die;
+    my $dstName = $1; $dstName =~ s/\//-/g;
+    return copyStoreFileToBootLocation($storePath, $dstDir, $dstName);
+}
+sub copyStoreFileToBootLocation {
+    my ($storePath, $dstDir, $dstName) = @_;
+    $storePath =~ /\/nix\/store\/(.*)/ or die;
+    my $dst = "$bootPath/$dstDir/$dstName";
     # Don't copy the file if $dst already exists.  This means that we
     # have to create $dst atomically to prevent partially copied
     # kernels or initrd if this script is ever interrupted.
     if (! -e $dst) {
         my $tmp = "$dst.tmp";
-        copy $path, $tmp or die "cannot copy $path to $tmp\n";
+        copy $storePath, $tmp or die "cannot copy $storePath to $tmp\n";
         rename $tmp, $dst or die "cannot rename $tmp to $dst\n";
     }
-    $copied{$dst} = 1;
-    return ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/kernels/$name";
+    return "$dstName";
 }
 
 sub addEntry {
     my ($name, $path) = @_;
     return unless -e "$path/kernel" && -e "$path/initrd";
 
+    my $xen = undef;
+    my $xenParams = -e "$path/xen-params" ? readFile("$path/xen-params") : "";
+    if (-e "$path/xen.efi" && -e "$path/xen.cfg" && $grubEfi ne "") {
+        return setupXenEfiEntry($name, $path);;
+    } elsif (-e "$path/xen.gz") {
+        $xen = copyToKernelsDir(Cwd::abs_path("$path/xen.gz"));
+    }
+
     my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
     my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
     if ($extraInitrd) {
         $initrd .= " " .$extraInitrdPath->path;
     }
-    my $xen = -e "$path/xen.gz" ? copyToKernelsDir(Cwd::abs_path("$path/xen.gz")) : undef;
 
     # FIXME: $confName
 
@@ -374,7 +393,6 @@ sub addEntry {
         "systemConfig=" . Cwd::abs_path($path) . " " .
         "init=" . Cwd::abs_path("$path/init") . " " .
         readFile("$path/kernel-params");
-    my $xenParams = $xen && -e "$path/xen-params" ? readFile("$path/xen-params") : "";
 
     if ($grubVersion == 1) {
         $conf .= "title $name\n";
@@ -399,6 +417,40 @@ sub addEntry {
     }
 }
 
+sub setupXenEfiEntry {
+    my ($name, $path) = @_;
+    if ($copyKernels == 0) {
+      die "config.boot.loader.grub.copyKernels currently must be true in order to make use of Xen under EFI"
+    }
+
+    # Determine directory name from xen.efi hash, and create the dir
+    my $systemPath = Cwd::abs_path($path); ($systemPath) = $systemPath =~ m/\/nix\/store\/(.*)/g; $systemPath =~ s/\//-/g;
+    my $systemHash = (split /-/, $systemPath)[0];
+    my $xenDirName = "kernels/$systemHash-xenEfi";
+    my $xenDir = "$bootPath/$xenDirName";
+    if (! -e $xenDir) {
+        mkdir $xenDir or die "cannot create Xen EFI directory $xenDir\n";
+    }
+    $copied{$xenDir} = 1;
+
+    # Copy xen.efi, xen.cfg, the kernel, and the initrd into place, with the correct names
+    my $xenEfi = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.efi"), $xenDirName, "xen.efi");
+    my $xenCfg = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.cfg"), $xenDirName, "xen.cfg");
+    my $kernel = copyStoreFileToBootLocation(Cwd::abs_path("$path/kernel"), $xenDirName, "kernel");
+    my $initrd = copyStoreFileToBootLocation(Cwd::abs_path("$path/initrd"), $xenDirName, "initrd");
+
+    # Setup grub menuentry
+    # my $xenEfiGrubLocation = ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/$xenDirName/xen.efi";
+    $conf .= "menuentry \"$name\" {\n";
+    $conf .= $grubBoot->search . "\n";
+    if ($extraInitrd) {
+        $conf .= $extraInitrdPath->search . "\n";
+    }
+    $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
+    $conf .= "  chainloader /$xenDirName/xen.efi\n";
+    $conf .= "}\n\n";
+}
+
 
 # Add default entries.
 $conf .= "$extraEntries\n" if $extraEntriesBeforeNixOS;
@@ -528,8 +580,13 @@ rename $tmpFile, $confFile or die "cannot rename $tmpFile to $confFile\n";
 # Remove obsolete files from $bootPath/kernels.
 foreach my $fn (glob "$bootPath/kernels/*") {
     next if defined $copied{$fn};
-    print STDERR "removing obsolete file $fn\n";
-    unlink $fn;
+    if (-d $fn) {
+        print STDERR "removing obsolete folder $fn\n";
+        rmtree($fn);
+    } else {
+        print STDERR "removing obsolete file $fn\n";
+        unlink $fn;
+    }
 }
 
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index f48a085ce57a..e440d6fe386c 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -1,25 +1,30 @@
 #! @python3@/bin/python3 -B
 import argparse
-import shutil
-import os
-import sys
+import ctypes
+import datetime
 import errno
-import subprocess
 import glob
+import os
+import os.path
+import re
+import shutil
+import subprocess
+import sys
 import tempfile
-import errno
 import warnings
-import ctypes
+
 libc = ctypes.CDLL("libc.so.6")
-import re
-import datetime
-import glob
-import os.path
+
+known_paths = []
 
 def copy_if_not_exists(source, dest):
     if not os.path.exists(dest):
         shutil.copyfile(source, dest)
 
+def mkdir_if_not_exists(dest):
+    if not os.path.exists(dest):
+        os.mkdir(dest)
+
 def system_dir(profile, generation):
     if profile:
         return "/nix/var/nix/profiles/system-profiles/%s-%d-link" % (profile, generation)
@@ -42,6 +47,11 @@ MEMTEST_BOOT_ENTRY = """title MemTest86
 efi /efi/memtest86/BOOTX64.efi
 """
 
+XEN_BOOT_ENTRY = """title NixOS{profile}
+version Generation {generation} {description}
+efi {xen}
+"""
+
 def write_loader_conf(profile, generation):
     with open("@efiSysMountPoint@/loader/loader.conf.tmp", 'w') as f:
         if "@timeout@" != "":
@@ -56,17 +66,31 @@ def write_loader_conf(profile, generation):
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
 
 def profile_path(profile, generation, name):
-    return os.readlink("%s/%s" % (system_dir(profile, generation), name))
+    return os.readlink(raw_profile_path(profile, generation, name))
+
+def raw_profile_path(profile, generation, name):
+    return "%s/%s" % (system_dir(profile, generation), name)
+
+def exists_in_profile(profile, generation, name):
+    return os.path.exists("%s/%s" % (system_dir(profile, generation), name))
 
 def copy_from_profile(profile, generation, name, dry_run=False):
+    global known_paths
     store_file_path = profile_path(profile, generation, name)
     suffix = os.path.basename(store_file_path)
     store_dir = os.path.basename(os.path.dirname(store_file_path))
     efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
+    full_dst_path = "@efiSysMountPoint@%s" % (efi_file_path)
     if not dry_run:
-        copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
+        copy_if_not_exists(store_file_path, full_dst_path)
+    known_paths.append(full_dst_path)
     return efi_file_path
 
+def copy_from_profile_to_boot_subpath(profile, generation, name, boot_subpath):
+    store_file_path = profile_path(profile, generation, name)
+    copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (boot_subpath))
+    return boot_subpath
+
 def describe_generation(generation_dir):
     try:
         with open("%s/nixos-version" % generation_dir) as f:
@@ -88,25 +112,57 @@ def describe_generation(generation_dir):
     return description
 
 def write_entry(profile, generation, machine_id):
-    kernel = copy_from_profile(profile, generation, "kernel")
-    initrd = copy_from_profile(profile, generation, "initrd")
+    global known_paths
+    is_xen_efi = exists_in_profile(profile, generation, "xen.efi")
+    xen = ""
+    if is_xen_efi:
+        # Create containing directory for the Xen boot configuration
+        xen_cfg_path = raw_profile_path(profile, generation, "xen.cfg")
+        gen_store_path = os.readlink(os.path.dirname(xen_cfg_path))
+        gen_store_dir = os.path.basename(gen_store_path)
+        gen_hash = gen_store_dir.split('-', 1)[0]
+        xen_efi_dir_path = "/efi/nixos/%s-xenEfi" % (gen_hash,)
+        mkdir_if_not_exists("@efiSysMountPoint@%s" % (xen_efi_dir_path))
+
+        # Copy files into place with correct names
+        copy_from_profile_to_boot_subpath(profile, generation, "kernel", "%s/kernel" % (xen_efi_dir_path,))
+        initrd = copy_from_profile_to_boot_subpath(profile, generation, "initrd", "%s/initrd" % (xen_efi_dir_path,))
+        xen = copy_from_profile_to_boot_subpath(profile, generation, "xen.efi", "%s/xen.efi" % (xen_efi_dir_path,))
+        copy_if_not_exists(xen_cfg_path, "@efiSysMountPoint@%s/xen.cfg" % (xen_efi_dir_path,))
+
+        known_paths.append("@efiSysMountPoint@%s" % (xen_efi_dir_path,))
+    else:
+        kernel = copy_from_profile(profile, generation, "kernel")
+        initrd = copy_from_profile(profile, generation, "initrd")
+        known_paths.append("@efiSysMountPoint@%s" % (kernel,))
+        known_paths.append("@efiSysMountPoint@%s" % (initrd,))
+
     try:
         append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
         subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
     except FileNotFoundError:
         pass
+
     if profile:
         entry_file = "@efiSysMountPoint@/loader/entries/nixos-%s-generation-%d.conf" % (profile, generation)
     else:
         entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
     generation_dir = os.readlink(system_dir(profile, generation))
     tmp_path = "%s.tmp" % (entry_file)
-    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
 
-    with open("%s/kernel-params" % (generation_dir)) as params_file:
-        kernel_params = kernel_params + params_file.read()
+    if not is_xen_efi:
+        kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+        with open("%s/kernel-params" % (generation_dir)) as params_file:
+            kernel_params = kernel_params + params_file.read()
+
     with open(tmp_path, 'w') as f:
-        f.write(BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
+        if is_xen_efi:
+            f.write(XEN_BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
+                    generation=generation,
+                    xen=xen,
+                    description=describe_generation(generation_dir)))
+        else:
+            f.write(BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
                     generation=generation,
                     kernel=kernel,
                     initrd=initrd,
@@ -138,26 +194,27 @@ def get_generations(profile=None):
     return [ (profile, int(line.split()[0])) for line in gen_lines ][-configurationLimit:]
 
 def remove_old_entries(gens):
+    global known_paths
     rex_profile = re.compile("^@efiSysMountPoint@/loader/entries/nixos-(.*)-generation-.*\.conf$")
     rex_generation = re.compile("^@efiSysMountPoint@/loader/entries/nixos.*-generation-(.*)\.conf$")
-    known_paths = []
-    for gen in gens:
-        known_paths.append(copy_from_profile(*gen, "kernel", True))
-        known_paths.append(copy_from_profile(*gen, "initrd", True))
     for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos*-generation-[1-9]*.conf"):
         try:
-            if rex_profile.match(path):
-                prof = rex_profile.sub(r"\1", path)
-            else:
-                prof = "system"
+            prof = rex_profile.sub(r"\1", path) if rex_profile.match(path) else None
             gen = int(rex_generation.sub(r"\1", path))
             if not (prof, gen) in gens:
+                print("Removing entry for %s - %s" % (prof, gen))
                 os.unlink(path)
         except ValueError:
             pass
     for path in glob.iglob("@efiSysMountPoint@/efi/nixos/*"):
-        if not path in known_paths and not os.path.isdir(path):
-            os.unlink(path)
+        if not path in known_paths and path != "@efiSysMountPoint@/efi/memtest86":
+        if path not in known_paths:
+            if os.path.isdir(path):
+                print("Removing obsolete folder %s" % (path,))
+                shutil.rmtree(path)
+            else:
+                print("Removing obsolete file %s" % (path,))
+                os.unlink(path)
 
 def get_profiles():
     if os.path.isdir("/nix/var/nix/profiles/system-profiles/"):
@@ -204,11 +261,11 @@ def main():
     gens = get_generations()
     for profile in get_profiles():
         gens += get_generations(profile)
-    remove_old_entries(gens)
     for gen in gens:
         write_entry(*gen, machine_id)
         if os.readlink(system_dir(*gen)) == args.default_config:
             write_loader_conf(*gen)
+    remove_old_entries(gens)
 
     memtest_entry_file = "@efiSysMountPoint@/loader/entries/memtest86.conf"
     if os.path.exists(memtest_entry_file):
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 70e575b6c0d2..8d038bafec56 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -144,13 +144,11 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
-    assertions = [ {
-      assertion = pkgs.stdenv.isx86_64;
-      message = "Xen currently not supported on ${pkgs.stdenv.hostPlatform.system}";
-    } {
-      assertion = config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false);
-      message = "Xen currently does not support EFI boot";
-    } ];
+    assertions = [
+      { assertion = pkgs.stdenv.isx86_64;
+        message = "Xen currently not supported on ${pkgs.stdenv.hostPlatform.system}";
+      }
+    ];
 
     virtualisation.xen.package = mkDefault pkgs.xen;
     virtualisation.xen.package-qemu = mkDefault pkgs.xen;
@@ -190,11 +188,25 @@ in
       optionals cfg.trace [ "loglvl=all" "guest_loglvl=all" ] ++
       optional (cfg.domain0MemorySize != 0) "dom0_mem=${toString cfg.domain0MemorySize}M";
 
-    system.extraSystemBuilderCmds =
-      ''
-        ln -s ${cfg.package}/boot/xen.gz $out/xen.gz
-        echo "${toString cfg.bootParams}" > $out/xen-params
-      '';
+    system.extraSystemBuilderCmds = let
+      efi = (config.boot.loader.grub.enable &&
+            config.boot.loader.grub.efiSupport == true) ||
+            config.boot.loader.systemd-boot.enable;
+    in optionalString efi ''
+      ln -s ${cfg.package}/boot/efi/nixos/xen*.efi $out/xen.efi
+      cat << EOF > $out/xen.cfg
+      [global]
+      default=xen
+
+      [xen]
+      options=${toString cfg.bootParams}
+      kernel=kernel systemConfig=$out init=$out/init $(cat $out/kernel-params)
+      ramdisk=initrd
+      EOF
+    '' + ''
+      ln -s ${cfg.package}/boot/xen.gz $out/xen.gz
+      echo "${toString cfg.bootParams}" > $out/xen-params
+    '';
 
     # Mount the /proc/xen pseudo-filesystem.
     system.activationScripts.xen =
