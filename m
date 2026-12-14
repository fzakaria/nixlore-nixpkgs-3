From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: use a valid version string in boot entries
Date: Mon, 14 Dec 2026 19:48:05 +0000
Message-ID: <602448.patch.e33faf0579ca@nixpkgs.nixlore.dev>
In-Reply-To: <602448@nixpkgs.nixlore.dev>
References: <602448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602448/commits/e33faf0579caf80fbc0411b80b9b81da734a6a4e
X-GitHub-Login: jeevcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since systemd 262, bootspec warns about Type #1 entries whose version
field is not a valid UAPI.10 version.

(cherry picked from commit 631492d5f25757c2f02f8e442aa150b360030fad)
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../boot/loader/systemd-boot/systemd-boot-builder.py      | 8 +++++---
 nixos/tests/systemd-boot.nix                              | 7 +++++--
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6ee42b7957d7..8b6fb5414265 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -405,16 +405,18 @@ def boot_file(
     build_time = int(system_dir(profile, generation, specialisation).stat().st_ctime)
     build_date = datetime.datetime.fromtimestamp(build_time).strftime("%F")
 
-    title = "{name}{profile}{specialisation}".format(
+    title = "{name}{profile}{specialisation} (Generation {generation} {label}, built on {build_date})".format(
         name=DISTRO_NAME,
         profile=" [" + profile + "]" if profile else "",
         specialisation=" (%s)" % specialisation if specialisation else "",
+        generation=generation,
+        label=bootspec.label,
+        build_date=build_date,
     )
-    description = f"Generation {generation} {bootspec.label}, built on {build_date}"
     boot_entry = (
         [
             f"title {title}",
-            f"version {description}",
+            f"version {generation}",
             f"linux /{str(kernel.path)}",
             f"initrd /{str(initrd.path)}",
         ]
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 93e58b8eabf2..24605b6b7eea 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -18,7 +18,7 @@ let
               title = "NixOS"
 
           conf_files = machine.succeed(
-              f"grep --files-with-matches 'version Generation {generation} NixOS' /boot/loader/entries/nixos-*.conf | xargs grep --line-regexp --fixed-strings --files-with-matches 'title {title}'"
+              f"grep --line-regexp --fixed-strings --files-with-matches 'version {generation}' /boot/loader/entries/nixos-*.conf | xargs grep --fixed-strings --files-with-matches 'title {title} (Generation {generation} NixOS'"
           ).split("\n")
 
           suffix = ""
@@ -233,7 +233,7 @@ let
             ''}
             machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
             machine.fail(
-              "grep --files-with-matches 'version Generation 1 NixOS' /boot/loader/entries/nixos-*.conf"
+              "grep --line-regexp --fixed-strings --files-with-matches 'version 1' /boot/loader/entries/nixos-*.conf"
             )
             check_generation(2)
           '';
@@ -266,6 +266,9 @@ in
 
           machine.succeed(f"grep 'sort-key nixos' {conf_file}")
 
+          bootctl_list = machine.succeed("bootctl list 2>&1")
+          assert "is not a valid version" not in bootctl_list, bootctl_list
+
           # Ensure we actually booted using systemd-boot
           # Magic number is the vendor UUID used by systemd-boot.
           machine.succeed(
