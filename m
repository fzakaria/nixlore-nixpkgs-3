From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/grub: fix EFI tests on aarch64 and emit plain serial text
Date: Fri, 28 Aug 2026 01:10:53 +0000
Message-ID: <557215.patch.07f06cb45849@nixpkgs.nixlore.dev>
In-Reply-To: <557215@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215/commits/07f06cb458493ce1bf6250c58ec324ef40563f9f
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GRUB tests from https://github.com/NixOS/nixpkgs/pull/542581 and
the installer tests use the x86-only "serial" terminal, which breaks
the UEFI tests on aarch64-linux and leaves escape sequences in the
console log.

On EFI, use "serial_efi0" (which EDK2 routes to the test driver's
serial port on both x86_64 and aarch64), and keep "serial" for BIOS.
Set terminfo to "dumb" so the menu is emitted as plain text.

Also attach nixosTests.os-prober to grub2's passthru.tests.

Assisted-by: Antigravity 1.5.3 (Gemini Helium)
---
 nixos/tests/grub/basic.nix           |  6 ++++--
 nixos/tests/grub/efi.nix             | 10 +++++++++-
 nixos/tests/grub/hashed-password.nix |  6 ++++--
 nixos/tests/grub/mirrored-boots.nix  |  5 ++++-
 nixos/tests/installer.nix            | 10 +++++++++-
 pkgs/by-name/gr/grub2/package.nix    |  1 +
 6 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/grub/basic.nix b/nixos/tests/grub/basic.nix
index 697681b1dc45..8d40e852cd0d 100644
--- a/nixos/tests/grub/basic.nix
+++ b/nixos/tests/grub/basic.nix
@@ -16,8 +16,10 @@
         enable = true;
         users.alice.password = "supersecret";
 
-        # OCR is not accurate enough
-        extraConfig = "serial; terminal_output serial";
+        # OCR is not accurate enough. Use GRUB's own serial terminal and the
+        # "dumb" terminfo type so the menu is emitted as plain sequential text
+        # without cursor-address or clear-screen escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/efi.nix b/nixos/tests/grub/efi.nix
index 953548bb24bb..308d116af2a9 100644
--- a/nixos/tests/grub/efi.nix
+++ b/nixos/tests/grub/efi.nix
@@ -22,7 +22,15 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        #
+        # GRUB's own "serial" terminal (8250/16550 COM ports) only exists on
+        # x86. On EFI, GRUB exposes the platform serial via the EFI SerialIO
+        # protocol as the terminfo terminal "serial_efi0", which EDK2 routes
+        # to the serial port the test reads; this works on both x86_64 and
+        # aarch64. We switch it to the "dumb" terminfo type so GRUB emits
+        # plain sequential text without cursor-address or clear-screen escape
+        # sequences, keeping the console log linear and readable.
+        extraConfig = "terminal_output serial_efi0; terminfo serial_efi0 dumb";
       };
       boot.loader.efi.canTouchEfiVariables = true;
     };
diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
index 191468f8b69a..b89d3295623d 100644
--- a/nixos/tests/grub/hashed-password.nix
+++ b/nixos/tests/grub/hashed-password.nix
@@ -30,8 +30,10 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically; OCR would work but is flakier, which matters for
-        # the multi-step interactive login exercised below.
-        extraConfig = "serial; terminal_output serial";
+        # the multi-step interactive login exercised below. Use the "dumb"
+        # terminfo type so the menu is emitted as plain sequential text
+        # without cursor-address or clear-screen escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/mirrored-boots.nix b/nixos/tests/grub/mirrored-boots.nix
index f3059bf675bc..dbf357967d17 100644
--- a/nixos/tests/grub/mirrored-boots.nix
+++ b/nixos/tests/grub/mirrored-boots.nix
@@ -31,7 +31,10 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        # Use the "dumb" terminfo type so the menu is emitted as plain
+        # sequential text without cursor-address or clear-screen escape
+        # sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 0aa9bd95e2bf..a3d691b7367f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -43,16 +43,24 @@ let
         system.extraDependencies = with pkgs; [ stdenvNoCC hello ];
 
         ${optionalString (bootLoader == "grub") ''
-          boot.loader.grub.extraConfig = "serial; terminal_output serial";
+          # Send GRUB output to the serial console so boot logs are captured
+          # cleanly. GRUB's own "serial" terminal (8250/16550 COM ports) only
+          # exists on x86; on EFI, GRUB exposes the platform serial via the EFI
+          # SerialIO protocol as the terminfo terminal "serial_efi0", which EDK2
+          # routes to the serial port. Use the "dumb" terminfo type so the menu
+          # is emitted as plain sequential text without cursor-address or
+          # clear-screen escape sequences.
           ${
             if grubUseEfi then
               ''
+                boot.loader.grub.extraConfig = "terminal_output serial_efi0; terminfo serial_efi0 dumb";
                 boot.loader.grub.device = "nodev";
                 boot.loader.grub.efiSupport = true;
                 boot.loader.grub.efiInstallAsRemovable = true; # XXX: needed for OVMF?
               ''
             else
               ''
+                boot.loader.grub.extraConfig = "serial; terminal_output serial; terminfo serial dumb";
                 boot.loader.grub.device = "${grubDevice}";
                 boot.loader.grub.fsIdentifier = "${grubIdentifier}";
               ''
diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 604583aa14d4..1ab446de64f9 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -342,6 +342,7 @@ stdenv.mkDerivation rec {
       nixos-install-simple = nixosTests.installer.simple;
       nixos-install-grub-uefi = nixosTests.installer.simpleUefiGrub;
       nixos-install-grub-uefi-spec = nixosTests.installer.simpleUefiGrubSpecialisation;
+      nixos-os-prober = nixosTests.os-prober;
     };
 
   meta = {
