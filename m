From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Sign systemd boot EFI images for secure booting.
Date: Sun, 13 Jan 2019 23:05:31 +0000
Message-ID: <53901.patch.357d388b5ba3@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/357d388b5ba34dd69e55738cdf9661459182947a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with efitools (`nix-shell -p efitools`)

and running with openssl in the shell environment:

    $ cd /home/grahamc/projects/grahamc/secure-boot
    $ uuidgen --random > GUID.txt
    $ openssl req -newkey rsa:4096 -nodes -keyout PK.key -new -x509 -sha256 -days 3650 -subj "/CN=my Platform Key/" -out PK.crt
    $ openssl x509 -outform DER -in PK.crt -out PK.cer
    $ cert-to-efi-sig-list -g "$(< GUID.txt)" PK.crt PK.esl
    $ sign-efi-sig-list -g "$(< GUID.txt)" -k PK.key -c PK.crt PK PK.esl PK.auth
    $ sign-efi-sig-list -g "$(< GUID.txt)" -c PK.crt -k PK.key PK /dev/null rm_PK.auth

    $ openssl req -newkey rsa:4096 -nodes -keyout KEK.key -new -x509 -sha256 -days 3650 -subj "/CN=my Key Exchange Key/" -out KEK.crt
    $ openssl x509 -outform DER -in KEK.crt -out KEK.cer
    $ cert-to-efi-sig-list -g "$(< GUID.txt)" KEK.crt KEK.esl
    $ sign-efi-sig-list -g "$(< GUID.txt)" -k PK.key -c PK.crt KEK KEK.esl KEK.auth

    $ openssl req -newkey rsa:4096 -nodes -keyout db.key -new -x509 -sha256 -days 3650 -subj "/CN=my Signature Database key/" -out db.crt
    $ openssl x509 -outform DER -in db.crt -out db.cer
    $ cert-to-efi-sig-list -g "$(< GUID.txt)" db.crt db.esl
    $ sign-efi-sig-list -g "$(< GUID.txt)" -k KEK.key -c KEK.crt db db.esl db.auth

and then loading the .auth files in my UEFI firmware, then setting in
my configuration.nix:

    boot = {
      loader = {
        systemd-boot = {
          enable = true;
          signed = true;
          signing-key = "/home/grahamc/projects/grahamc/secure-boot/db.key";
          signing-certificate = "/home/grahamc/projects/grahamc/secure-boot/db.crt";
        };
      };
    };

and running `nixos-rebuild boot` I was able to secure-boot my laptop.

Note: this code signs EVERY boot entry for NixOS, and the BOOT files
from systemd (even if they're already tampered with! since this code
doesn't replace it.) AND does not allow a graceful key phase out. If
the key is replaced in gen2, gen1's boot EFI is deleted and replaced
with a new version.

Also note this only works on x86-64 due to the assumptions in the
builder.py.

Finally, you can have much fewer generations: each generation on my
laptop takes 20MB in /boot.

Info taken from:

 - https://wiki.archlinux.org/index.php/Secure_Boot#Using_your_own_keys
 - https://systemd.io/BOOT_LOADER_SPECIFICATION#type-2-efi-unified-kernel-images
 - https://www.freedesktop.org/software/systemd/man/os-release.html
---
 .../systemd-boot/systemd-boot-builder.py      | 82 ++++++++++++++++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 40 ++++++++-
 2 files changed, 120 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6016a85ea061..4f06356075e8 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -26,6 +26,11 @@ def system_dir(profile, generation):
     else:
         return "/nix/var/nix/profiles/system-%d-link" % (generation)
 
+SECURE_BOOT_ENTRY = """title NixOS{profile}
+version Generation {generation} {description} (Secure Boot)
+efi {efi}
+"""
+
 BOOT_ENTRY = """title NixOS{profile}
 version Generation {generation} {description}
 linux {kernel}
@@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
             f.write("machine-id %s\n" % machine_id)
     os.rename(tmp_path, entry_file)
 
+def write_secureboot_entry(profile, generation, machine_id):
+    if profile:
+        entry_file = "@efiSysMountPoint@/loader/entries/nixos-%s-generation-%d.conf" % (profile, generation)
+        efi_file_relative = "EFI/nixos/nixos-%s-generation-%d.efi" % (profile, generation)
+        efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
+    else:
+        entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
+        efi_file_relative = "EFI/nixos/nixos-generation-%d.efi" % (generation)
+        efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
+
+    initrd = "%s.initrd.tmp" % (efi_file)
+    shutil.copyfile(
+        profile_path(profile, generation, "initrd"),
+        initrd
+    )
+
+    try:
+        append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
+        subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
+    except FileNotFoundError:
+        pass
+
+    generation_dir = os.readlink(system_dir(profile, generation))
+    tmp_path = "%s.tmp" % (efi_file)
+
+    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+    with open("%s/kernel-params" % (generation_dir)) as params_file:
+        kernel_params = kernel_params + params_file.read()
+    kernel_param_file = "%s.kernel_params.tmp" % (efi_file)
+    with open(kernel_param_file, 'w') as f:
+        f.write(kernel_params)
+
+    subprocess.check_call([
+        "@binutils@/bin/objcopy",
+        "--add-section", ".osrel={}/etc/os-release".format(generation_dir), "--change-section-vma", ".osrel=0x20000",
+        "--add-section", ".cmdline={}".format(kernel_param_file),           "--change-section-vma", ".cmdline=0x30000",
+        "--add-section", ".linux={}/kernel".format(generation_dir),         "--change-section-vma", ".linux=0x40000",
+        "--add-section", ".initrd={}".format(initrd),                       "--change-section-vma", ".initrd=0x3000000",
+        "{}/sw/lib/systemd/boot/efi/linuxx64.efi.stub".format(generation_dir),
+        tmp_path
+    ])
+    sign_path(tmp_path, efi_file)
+
+    entry_tmp = entry_file + ".tmp";
+    with open(entry_tmp, 'w') as fp:
+        fp.write(SECURE_BOOT_ENTRY.format(
+            profile=" [" + profile + "]" if profile else "",
+            generation=generation,
+            efi=efi_file_relative,
+            description=describe_generation(generation_dir)
+        ))
+        if machine_id is not None:
+            fp.write("machine-id %s\n" % machine_id)
+
+    os.rename(entry_tmp, entry_file)
+    os.unlink(tmp_path)
+    os.unlink(kernel_param_file)
+    os.unlink(initrd)
+
+def sign_path(src, output):
+    subprocess.check_call([
+        "@sbsigntool@/bin/sbsign",
+        "--key", "@signingKey@",
+        "--cert", "@signingCertificate@",
+        "--output", output,
+        src
+    ])
+
 def mkdir_p(path):
     try:
         os.makedirs(path)
@@ -190,12 +263,19 @@ def main():
     mkdir_p("@efiSysMountPoint@/efi/nixos")
     mkdir_p("@efiSysMountPoint@/loader/entries")
 
+    if "@signed@" == "1":
+        sign_path("@efiSysMountPoint@/EFI/BOOT/BOOTX64.EFI", "@efiSysMountPoint@/EFI/BOOT/BOOTX64.EFI")
+        sign_path("@efiSysMountPoint@/EFI/systemd/systemd-bootx64.efi", "@efiSysMountPoint@/EFI/systemd/systemd-bootx64.efi")
+
     gens = get_generations()
     for profile in get_profiles():
         gens += get_generations(profile)
     remove_old_entries(gens)
     for gen in gens:
-        write_entry(*gen, machine_id)
+        if "@signed@"== "1":
+            write_secureboot_entry(*gen, machine_id)
+        else:
+            write_entry(*gen, machine_id)
         if os.readlink(system_dir(*gen)) == args.default_config:
             write_loader_conf(*gen)
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 9ad2a2779e18..c5137c4503e6 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -12,7 +12,9 @@ let
 
     isExecutable = true;
 
-    inherit (pkgs.buildPackages) python3;
+    inherit (pkgs.buildPackages) python3 sbsigntool;
+
+    binutils = pkgs.buildPackages.binutils-unwrapped;
 
     systemd = config.systemd.package;
 
@@ -25,6 +27,10 @@ let
     inherit (cfg) consoleMode;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
+
+    inherit (cfg) signed;
+    signingKey = if cfg.signed then cfg.signing-key else "/no-signing-key";
+    signingCertificate = if cfg.signed then cfg.signing-certificate else "/no-signing-crt";
   };
 in {
 
@@ -41,6 +47,38 @@ in {
       description = "Whether to enable the systemd-boot (formerly gummiboot) EFI boot manager";
     };
 
+    signed = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Whether or not the bootloader files, including systemd-boot
+        EFI programs should be signed.
+      '';
+    };
+
+    signing-key = mkOption {
+      type = types.path;
+      example = "/root/secure-boot/db.key";
+      description = ''
+        The <literal>db.key</literal> signing key, for signing EFI
+        programs. Note: Do not pass a store path. Passing the key like
+        <literal>signing-key = ./db.key;</literal> will copy the
+        private key in to the Nix store and make it world-readable.
+
+        Instead, pass the path as an absolute path string, like:
+        <literal>signing-key = "/root/secure-boot/db.key";</literal>.
+      '';
+    };
+
+    signing-certificate = mkOption {
+      type = types.path;
+      example = "/root/secure-boot/db.crt";
+      description = ''
+        The <literal>db.crt</literal> signing certificate, for signing
+        EFI programs. Note: certificate files are not private.
+      '';
+    };
+
     editor = mkOption {
       default = true;
 
