From: "Kai Harries" <kai.harries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix errors introduced by previous commit
Date: Fri, 02 Jun 2017 06:08:57 +0000
Message-ID: <26318.patch.a5b1bf03e901@nixpkgs.nixlore.dev>
In-Reply-To: <26318@nixpkgs.nixlore.dev>
References: <26318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26318/commits/a5b1bf03e9019af8cfd2d8eac639a31d1398eae6
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot-builder.py       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index bbaa9a600acc..779005c0df52 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -107,7 +107,7 @@ def remove_old_entries(gens):
     for gen in gens:
         known_paths.append(copy_from_profile(*gen, "kernel", True))
         known_paths.append(copy_from_profile(*gen, "initrd", True))
-    for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos-*-generation-[1-9]*.conf"):
+    for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos*-generation-[1-9]*.conf"):
         try:
             if rex_profile.match(path):
                 prof = rex_profile.sub(r"\1", path)
@@ -123,9 +123,12 @@ def remove_old_entries(gens):
             os.unlink(path)
 
 def get_profiles():
-    return [x
+    if os.path.isdir("/nix/var/nix/profiles/system-profiles/"):
+        return [x
             for x in os.listdir("/nix/var/nix/profiles/system-profiles/")
             if not x.endswith("-link")]
+    else:
+        return []
 
 def main():
     parser = argparse.ArgumentParser(description='Update NixOS-related systemd-boot files')
