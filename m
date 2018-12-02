From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: Check whether the device already exists
Date: Sun, 02 Dec 2018 00:22:32 +0000
Message-ID: <51354.patch.14b0a4f1ad70@nixpkgs.nixlore.dev>
In-Reply-To: <51354@nixpkgs.nixlore.dev>
References: <51354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51354/commits/14b0a4f1ad705df660af603a27e27bb2b7a8c21a
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new reuse behaviour is cool and really useful but it breaks one of
my use cases. When using kexec, I have a script which will unlock the
disks in my initrd. However, do_open_passphrase will fail if the disk is
already unlocked.

(cherry picked from commit 9cd4ce98bfc11292fbebc6b85d14bb386e82c9a8)
Reason: The new behaviour breaks my existing setup and I'd like to have
it fixed before March.
---
 nixos/modules/system/boot/luksroot.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index ed8b9f01e275..bcbb48e4958d 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -107,6 +107,11 @@ let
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
