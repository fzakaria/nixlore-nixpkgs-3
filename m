From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot tests: fix globbing in qemu configuration
Date: Sun, 21 Jul 2019 06:44:17 +0000
Message-ID: <65214.patch.28f92d8f5e96@nixpkgs.nixlore.dev>
In-Reply-To: <65214@nixpkgs.nixlore.dev>
References: <65214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65214/commits/28f92d8f5e9656a771fdf88c5f5376ba28d65641
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the refactoring for IPXE the configuration was literal perl
code and included a call to `glob`. After refactoring it became a map
of strings, where those strings contained the old perl
code. Ultimately this was passing perl fragements to the shell
interpreting the qemu command line. To restore the globbing behaviour,
we can inject the equivalent shell glob.
---
 nixos/tests/boot.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index 12a34d4401f6..cbf9511dda64 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -78,21 +78,21 @@ let
 in {
 
     biosCdrom = makeBootTest "bios-cdrom" {
-      cdrom = ''glob("${iso}/iso/*.iso")'';
+      cdrom = "$(echo ${iso}/iso/*.iso)";
     };
 
     biosUsb = makeBootTest "bios-usb" {
-      usb = ''glob("${iso}/iso/*.iso")'';
+      usb = "$(echo ${iso}/iso/*.iso)";
     };
 
     uefiCdrom = makeBootTest "uefi-cdrom" {
-      cdrom = ''glob("${iso}/iso/*.iso"'';
-      bios = ''"${pkgs.OVMF.fd}/FV/OVMF.fd"'';
+      cdrom = "$(echo ${iso}/iso/*.iso)";
+      bios = "${pkgs.OVMF.fd}/FV/OVMF.fd";
     };
 
     uefiUsb = makeBootTest "uefi-usb" {
-      usb = ''glob("${iso}/iso/*.iso")'';
-      bios = ''"${pkgs.OVMF.fd}/FV/OVMF.fd"'';
+      usb = "$(echo ${iso}/iso/*.iso)";
+      bios = "${pkgs.OVMF.fd}/FV/OVMF.fd";
     };
 
     biosNetboot = makeNetbootTest "bios" {};
