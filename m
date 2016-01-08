From: "Daniel Barlow" <dan@telent.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gummiboot-builder.py writes entries for NixOS under Xen
Date: Fri, 08 Jan 2016 09:04:02 +0000
Message-ID: <12230.patch.beb21ee1d8d5@nixpkgs.nixlore.dev>
In-Reply-To: <12230@nixpkgs.nixlore.dev>
References: <12230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12230/commits/beb21ee1d8d50c8e5ea2d5f0f585344307db78fc
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't yet know if they're correct as my laptop seems to have
issues booting UEFI. #neverbuyingsamsungagain
---
 .../loader/gummiboot/gummiboot-builder.py     | 40 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py b/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py
index ef431a7732e1..407313f7da4d 100644
--- a/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py
+++ b/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py
@@ -30,6 +30,33 @@ def write_entry(generation, kernel, initrd):
         print >> f, "options %s" % (kernel_params)
     os.rename(tmp_path, entry_file)
 
+def write_xen_entry(generation, xen):
+    entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
+    generation_dir = os.readlink(system_dir(generation))
+    tmp_path = "%s.tmp" % (entry_file)
+    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+    with open(tmp_path, 'w') as f:
+        print >> f, "title NixOS Xen Dom0"
+        print >> f, "version Generation %d" % (generation)
+        if machine_id is not None: print >> f, "machine-id %s" % (machine_id)
+        print >> f, "efi %s" % (xen)
+    os.rename(tmp_path, entry_file)
+
+def write_xen_cfg(generation, xen, kernel, initrd):
+    cfg_file = "@efiSysMountPoint@%s.cfg" % (os.path.splitext(xen)[0])
+    generation_dir = os.readlink(system_dir(generation))
+    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+    with open("%s/kernel-params" % (generation_dir)) as params_file:
+        kernel_params = kernel_params + params_file.read()
+    with open("%s/xen-params" % (generation_dir)) as params_file:
+        xen_params = params_file.read()
+    tmp_path = "%s.tmp" % (cfg_file)
+    with open(tmp_path, 'w') as f:
+        if machine_id is not None: print >> f, "# machine-id %s" % (machine_id)
+        print >> f, "[global]\ndefault=xen"
+        print >> f, "[xen]\noptions=%s\nkernel=%s %s\nramdisk=%s\n" % (xen_params, os.path.basename(kernel), kernel_params, os.path.basename(initrd))
+    os.rename(tmp_path, cfg_file)
+
 def write_loader_conf(generation):
     with open("@efiSysMountPoint@/loader/loader.conf.tmp", 'w') as f:
         if "@timeout@" != "":
@@ -37,10 +64,13 @@ def write_loader_conf(generation):
         print >> f, "default nixos-generation-%d" % (generation)
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
 
+def exists_in_profile(generation, name):
+    return os.path.exists("%s/%s" % (system_dir(generation), name))
+ 
 def copy_from_profile(generation, name, dry_run=False):
     store_file_path = os.readlink("%s/%s" % (system_dir(generation), name))
     suffix = os.path.basename(store_file_path)
-    store_dir = os.path.basename(os.path.dirname(store_file_path))
+    store_dir = os.path.basename(os.readlink(system_dir(generation)))
     efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
     if not dry_run:
         copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
@@ -49,7 +79,13 @@ def copy_from_profile(generation, name, dry_run=False):
 def add_entry(generation):
     efi_kernel_path = copy_from_profile(generation, "kernel")
     efi_initrd_path = copy_from_profile(generation, "initrd")
-    write_entry(generation, efi_kernel_path, efi_initrd_path)
+    if exists_in_profile(generation, "xen.efi"):
+	print "xen %d" % (generation)
+        efi_xen_path = copy_from_profile(generation, "xen.efi")
+        write_xen_entry(generation, efi_xen_path)
+        write_xen_cfg(generation, efi_xen_path, efi_kernel_path, efi_initrd_path)
+    else:
+        write_entry(generation, efi_kernel_path, efi_initrd_path)
 
 def mkdir_p(path):
     try:
