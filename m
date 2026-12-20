From: "Pranav Sivaraman" <pranavsivaraman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: handle empty /etc/machine-id
Date: Sun, 20 Dec 2026 20:32:10 +0000
Message-ID: <605193.patch.78f4b15f5b99@nixpkgs.nixlore.dev>
In-Reply-To: <605193@nixpkgs.nixlore.dev>
References: <605193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605193/commits/78f4b15f5b99d13e084d431b92b3b74777331c1d
X-GitHub-Login: pranav-sivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220203210.RBlrZKuiW2aTIEKwyQjNf_k8xEiGP1AowMzRZEvhucU@z>

Signed-off-by: Pranav Sivaraman <pranavsivaraman@gmail.com>
---
 .../boot/loader/systemd-boot/systemd-boot-builder.py       | 2 +-
 nixos/tests/systemd-boot.nix                               | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..a7d361157aeb 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -478,7 +478,7 @@ def get_profiles() -> list[str]:
 def install_bootloader(args: argparse.Namespace) -> None:
     try:
         with open("/etc/machine-id") as machine_file:
-            machine_id = machine_file.readlines()[0].strip()
+            machine_id = machine_file.readline().strip() or None
     except IOError as e:
         if e.errno != errno.ENOENT:
             raise
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 24605b6b7eea..133f11cf3dae 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -277,6 +277,13 @@ in
 
           # "bootctl install" should have created an EFI entry
           machine.succeed('efibootmgr | grep "Linux Boot Manager"')
+
+          # Empty /etc/machine-id (e.g. immutable /etc via system.etc.overlay
+          # with mutable = false) must not break the bootloader installer.
+          machine.succeed("rm -f /etc/machine-id && touch /etc/machine-id")
+          machine.succeed("/run/current-system/bin/switch-to-configuration boot")
+          conf_file = check_generation(1)[0]
+          machine.fail(f"grep '^machine-id' {conf_file}")
         '';
     }
   );
