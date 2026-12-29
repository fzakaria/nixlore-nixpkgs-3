From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-enter: check for the system instead of /etc/NIXOS
Date: Tue, 29 Dec 2026 11:17:55 +0000
Message-ID: <608883.patch.55dcfc101153@nixpkgs.nixlore.dev>
In-Reply-To: <608883@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883/commits/55dcfc101153d152aa7375bf6b8c1740a42d069c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to stop relying on /etc/NIXOS in favour of the standard
/etc/os-release, but that is not always readable when nixos-enter runs.
Check for the system itself instead.
---
 nixos/tests/installer.nix                      | 11 ++++++++++-
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh     |  5 +++--
 pkgs/by-name/ni/nixos-install/nixos-install.sh |  2 +-
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index bc3e30260894..76d3b2a47829 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -228,7 +228,16 @@ let
       with subtest("Do it again to make sure it's idempotent"):
           installer.succeed("nixos-install < /dev/null >&2")
 
-      with subtest("Check that we can build things in nixos-enter"):
+      with subtest("nixos-enter rejects a root without a system"):
+          installer.succeed("mkdir /tmp/empty-root")
+          output = installer.fail("nixos-enter --root /tmp/empty-root -- true 2>&1")
+          assert "no NixOS system found" in output, output
+
+      with subtest("nixos-enter accepts a system path that traverses the profile"):
+          installer.succeed("nixos-enter --system /nix/var/nix/profiles/system/ -- true")
+
+      with subtest("Check that we can build things in nixos-enter without /etc/NIXOS"):
+          installer.succeed("rm --force /mnt/etc/NIXOS")
           installer.succeed(
               """
               nixos-enter -- nix-build --option substitute false -E 'derivation {
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index df9fc3681349..4c048a810c97 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -53,8 +53,9 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
-if [[ ! -e $mountPoint/etc/NIXOS ]]; then
-    echo "$0: '$mountPoint' is not a NixOS installation" >&2
+# The profile's absolute symlink target only resolves inside the chroot.
+if [[ ! -L $mountPoint/nix/var/nix/profiles/system && ! -e $mountPoint/$system ]]; then
+    echo "$0: no NixOS system found in '$mountPoint', '$system' does not exist (is /nix mounted?)" >&2
     exit 126
 fi
 
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 43e4e747b216..8d3af3b0aba6 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -299,8 +299,8 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
         --extra-substituters "$sub" \
         -p "$mountPoint"/nix/var/nix/profiles/system --set "$system" "${verbosity[@]}"
 
-# Mark the target as a NixOS installation, otherwise switch-to-configuration will chicken out.
 mkdir -m 0755 -p "$mountPoint/etc"
+# Older versions of nixos-enter require this file.
 touch "$mountPoint/etc/NIXOS"
 
 # Switch to the new system configuration.  This will install Grub with
