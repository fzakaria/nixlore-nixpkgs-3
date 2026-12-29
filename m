From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.systemd-boot.update: check the EFI boot entries
Date: Tue, 29 Dec 2026 21:01:22 +0000
Message-ID: <609109.patch.7886f9df13c1@nixpkgs.nixlore.dev>
In-Reply-To: <609109@nixpkgs.nixlore.dev>
References: <609109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609109/commits/7886f9df13c183bec7dfde0a263d5cfc06f9ce3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
(cherry picked from commit 098cb9fd935aaff263fdc2358ddfd16c878c31f6)
---
 nixos/tests/systemd-boot.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 24605b6b7eea..fe0f9636ffa1 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -482,6 +482,13 @@ in
           assert 'to "/boot/EFI/systemd/systemd-bootx64.efi"' in output, "systemd-boot not copied to to /boot/EFI/systemd/systemd-bootx64.efi"
           assert 'to "/boot/EFI/BOOT/BOOTX64.EFI"' in output, "systemd-boot not copied to to /boot/EFI/BOOT/BOOTX64.EFI"
 
+          with subtest("Test that the EFI boot entries point at the ESP"):
+              esp = machine.succeed(
+                  "lsblk --noheadings --output PARTUUID $(findmnt --noheadings --types vfat --output SOURCE /boot)"
+              ).strip()
+              entries = machine.succeed("efibootmgr | grep 'Linux Boot Manager'")
+              assert all(esp in entry for entry in entries.splitlines()), f"Expected all entries on {esp}:\n{entries}"
+
           with subtest("Test that updating works with lowercase bootx64.efi"):
               machine.succeed(
                   # Move to tmp file name first, otherwise mv complains the new location is the same
