From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/grub: fix EFI tests on aarch64 and emit plain serial text
Date: Fri, 28 Aug 2026 01:10:53 +0000
Message-ID: <557215.patch.8b917f5ac73e@nixpkgs.nixlore.dev>
In-Reply-To: <557215@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215/commits/8b917f5ac73efda489bbbf322004fa7dec27cab6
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
 nixos/tests/grub/basic.nix           | 4 ++--
 nixos/tests/grub/efi.nix             | 4 +++-
 nixos/tests/grub/hashed-password.nix | 5 +++--
 nixos/tests/grub/mirrored-boots.nix  | 3 ++-
 nixos/tests/installer.nix            | 5 ++++-
 pkgs/by-name/gr/grub2/package.nix    | 1 +
 6 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/grub/basic.nix b/nixos/tests/grub/basic.nix
index 697681b1dc45..cb896507bf8d 100644
--- a/nixos/tests/grub/basic.nix
+++ b/nixos/tests/grub/basic.nix
@@ -16,8 +16,8 @@
         enable = true;
         users.alice.password = "supersecret";
 
-        # OCR is not accurate enough
-        extraConfig = "serial; terminal_output serial";
+        # OCR is not accurate enough; "dumb" avoids escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/efi.nix b/nixos/tests/grub/efi.nix
index 953548bb24bb..5bf885eef51a 100644
--- a/nixos/tests/grub/efi.nix
+++ b/nixos/tests/grub/efi.nix
@@ -22,7 +22,9 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        # "serial" is x86-only; EFI exposes SerialIO as "serial_efi0", and
+        # "dumb" avoids escape sequences.
+        extraConfig = "terminal_output serial_efi0; terminfo serial_efi0 dumb";
       };
       boot.loader.efi.canTouchEfiVariables = true;
     };
diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
index 191468f8b69a..436622f6028e 100644
--- a/nixos/tests/grub/hashed-password.nix
+++ b/nixos/tests/grub/hashed-password.nix
@@ -30,8 +30,9 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically; OCR would work but is flakier, which matters for
-        # the multi-step interactive login exercised below.
-        extraConfig = "serial; terminal_output serial";
+        # the multi-step interactive login exercised below. "dumb" avoids
+        # escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/mirrored-boots.nix b/nixos/tests/grub/mirrored-boots.nix
index f3059bf675bc..c5025e555495 100644
--- a/nixos/tests/grub/mirrored-boots.nix
+++ b/nixos/tests/grub/mirrored-boots.nix
@@ -31,7 +31,8 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        # "dumb" avoids escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 0aa9bd95e2bf..358410a60948 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -43,16 +43,19 @@ let
         system.extraDependencies = with pkgs; [ stdenvNoCC hello ];
 
         ${optionalString (bootLoader == "grub") ''
-          boot.loader.grub.extraConfig = "serial; terminal_output serial";
+          # "serial" is x86-only; EFI exposes SerialIO as "serial_efi0", and
+          # "dumb" avoids escape sequences.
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
