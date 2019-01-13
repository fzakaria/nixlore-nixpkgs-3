From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] systemd-boot-builder: don't needlessly copy the initrd
Date: Sun, 13 Jan 2019 23:05:32 +0000
Message-ID: <53901.patch.68f71394a256@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/68f71394a256e480b9ab2e0560012c1e91f7335b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only copy if we need to append initrd secrets, and even then
don't copy to the EFI partition.
---
 .../systemd-boot/systemd-boot-builder.py      | 94 +++++++++----------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 4f06356075e8..cb7b4c5eca89 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -122,54 +122,54 @@ def write_secureboot_entry(profile, generation, machine_id):
         efi_file_relative = "EFI/nixos/nixos-generation-%d.efi" % (generation)
         efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
 
-    initrd = "%s.initrd.tmp" % (efi_file)
-    shutil.copyfile(
-        profile_path(profile, generation, "initrd"),
-        initrd
-    )
-
-    try:
+    with tempfile.TemporaryDirectory() as tmpdir:
         append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
-        subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
-    except FileNotFoundError:
-        pass
-
-    generation_dir = os.readlink(system_dir(profile, generation))
-    tmp_path = "%s.tmp" % (efi_file)
-
-    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
-    with open("%s/kernel-params" % (generation_dir)) as params_file:
-        kernel_params = kernel_params + params_file.read()
-    kernel_param_file = "%s.kernel_params.tmp" % (efi_file)
-    with open(kernel_param_file, 'w') as f:
-        f.write(kernel_params)
-
-    subprocess.check_call([
-        "@binutils@/bin/objcopy",
-        "--add-section", ".osrel={}/etc/os-release".format(generation_dir), "--change-section-vma", ".osrel=0x20000",
-        "--add-section", ".cmdline={}".format(kernel_param_file),           "--change-section-vma", ".cmdline=0x30000",
-        "--add-section", ".linux={}/kernel".format(generation_dir),         "--change-section-vma", ".linux=0x40000",
-        "--add-section", ".initrd={}".format(initrd),                       "--change-section-vma", ".initrd=0x3000000",
-        "{}/sw/lib/systemd/boot/efi/linuxx64.efi.stub".format(generation_dir),
-        tmp_path
-    ])
-    sign_path(tmp_path, efi_file)
-
-    entry_tmp = entry_file + ".tmp";
-    with open(entry_tmp, 'w') as fp:
-        fp.write(SECURE_BOOT_ENTRY.format(
-            profile=" [" + profile + "]" if profile else "",
-            generation=generation,
-            efi=efi_file_relative,
-            description=describe_generation(generation_dir)
-        ))
-        if machine_id is not None:
-            fp.write("machine-id %s\n" % machine_id)
-
-    os.rename(entry_tmp, entry_file)
-    os.unlink(tmp_path)
-    os.unlink(kernel_param_file)
-    os.unlink(initrd)
+        if os.path.exists(append_initrd_secrets):
+            initrd = f"{tmpdir}/initrd"
+            shutil.copyfile(
+                profile_path(profile, generation, "initrd"),
+                initrd
+            )
+
+            subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
+        else:
+            initrd = profile_path(profile, generation, "initrd"),
+
+        generation_dir = os.readlink(system_dir(profile, generation))
+        tmp_path = "%s.tmp" % (efi_file)
+
+        kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+        with open("%s/kernel-params" % (generation_dir)) as params_file:
+            kernel_params = kernel_params + params_file.read()
+        kernel_param_file = "%s.kernel_params.tmp" % (efi_file)
+        with open(kernel_param_file, 'w') as f:
+            f.write(kernel_params)
+
+        subprocess.check_call([
+            "@binutils@/bin/objcopy",
+            "--add-section", ".osrel={}/etc/os-release".format(generation_dir), "--change-section-vma", ".osrel=0x20000",
+            "--add-section", ".cmdline={}".format(kernel_param_file),           "--change-section-vma", ".cmdline=0x30000",
+            "--add-section", ".linux={}/kernel".format(generation_dir),         "--change-section-vma", ".linux=0x40000",
+            "--add-section", ".initrd={}".format(initrd),                       "--change-section-vma", ".initrd=0x3000000",
+            "{}/sw/lib/systemd/boot/efi/linuxx64.efi.stub".format(generation_dir),
+            tmp_path
+        ])
+        sign_path(tmp_path, efi_file)
+
+        entry_tmp = entry_file + ".tmp";
+        with open(entry_tmp, 'w') as fp:
+            fp.write(SECURE_BOOT_ENTRY.format(
+                profile=" [" + profile + "]" if profile else "",
+                generation=generation,
+                efi=efi_file_relative,
+                description=describe_generation(generation_dir)
+            ))
+            if machine_id is not None:
+                fp.write("machine-id %s\n" % machine_id)
+
+        os.rename(entry_tmp, entry_file)
+        os.unlink(tmp_path)
+        os.unlink(kernel_param_file)
 
 def sign_path(src, output):
     subprocess.check_call([
