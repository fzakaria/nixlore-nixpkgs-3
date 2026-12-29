From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-enter: only create /root, /tmp and /var/tmp
Date: Tue, 29 Dec 2026 11:40:58 +0000
Message-ID: <608893.patch.2cd46f53fe3b@nixpkgs.nixlore.dev>
In-Reply-To: <608893@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893/commits/2cd46f53fe3b83a9477f51f252c438a4b97f1105
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the only tmpfiles entries that are needed inside the chroot. All
others are created on boot, when the users they refer to exist.
---
 nixos/tests/systemd-machinectl.nix         | 3 ---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 4 ++--
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 6f74384ed22b..eeaf28244720 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -242,9 +242,6 @@ in
     # Install container
     machine.succeed("nixos-install --root ${containerRoot} --system ${containerSystem} --no-channel-copy --no-root-passwd");
 
-    # Allow systemd-nspawn to apply user namespace on immutable files
-    machine.succeed("chattr -i ${containerRoot}/var/empty");
-
     # Test machinectl start
     machine.succeed("machinectl start ${containerName}");
     machine.wait_until_succeeds("systemctl -M ${containerName} is-active default.target");
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index f4e71df31311..4fbc835793dc 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -138,9 +138,9 @@ chroot_add_temporary_users() {
     # Run the activation script. Set $LOCALE_ARCHIVE to suppress some Perl locale warnings.
     LOCALE_ARCHIVE="$system/sw/lib/locale/locale-archive" IN_NIXOS_ENTER=1 chroot "$mountPoint" "$system/activate" 1>&2 || true
 
-    # Create /tmp. This is needed for nix-build and the NixOS activation script to work.
+    # Only create what is needed inside the chroot, the rest is created on boot.
     # Hide the unhelpful "failed to replace specifiers" errors caused by missing /etc/machine-id.
-    chroot "$mountPoint" "$system/sw/bin/systemd-tmpfiles" --create --remove -E 2> /dev/null || true
+    chroot "$mountPoint" "$system/sw/bin/systemd-tmpfiles" --create --prefix=/root --prefix=/tmp --prefix=/var/tmp 2> /dev/null || true
 )
 
 # HOSTNAME is unset to not accidentally build a nixos configuration named like the ISO.
