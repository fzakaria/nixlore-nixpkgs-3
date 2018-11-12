From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: Check whether the device already exists
Date: Mon, 12 Nov 2018 19:36:37 +0000
Message-ID: <50281.patch.9cd4ce98bfc1@nixpkgs.nixlore.dev>
In-Reply-To: <50281@nixpkgs.nixlore.dev>
References: <50281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50281/commits/9cd4ce98bfc11292fbebc6b85d14bb386e82c9a8
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new reuse behaviour is cool and really useful but it breaks one of
my use cases. When using kexec, I have a script which will unlock the
disks in my initrd. However, do_open_passphrase will fail if the disk is
already unlocked.
---
 nixos/modules/system/boot/luksroot.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 018e7b2e7f89..ff3f2a1398a3 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -118,6 +118,11 @@ let
     do_open_passphrase() {
         local passphrase
 
+        # Return if already unlocked
+        if ! cryptsetup status "${name}" > /dev/null; then
+          return
+        fi
+
         while true; do
             echo -n "Passphrase for ${device}: "
             passphrase=
