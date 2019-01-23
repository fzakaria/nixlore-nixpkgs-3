From: "Adrian Parvin D. Ouano" <adrianparvino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Support wrapping a file system under LUKS
Date: Wed, 23 Jan 2019 10:21:30 +0000
Message-ID: <54494.patch.b168f9fda09b@nixpkgs.nixlore.dev>
In-Reply-To: <54494@nixpkgs.nixlore.dev>
References: <54494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54494/commits/b168f9fda09b552776ee9bef81ca57c184cb9eab
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: 47808d8b7d8
---
 nixos/lib/wrap-luks.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 nixos/lib/wrap-luks.nix

diff --git a/nixos/lib/wrap-luks.nix b/nixos/lib/wrap-luks.nix
new file mode 100644
index 000000000000..5d2ba442de1e
--- /dev/null
+++ b/nixos/lib/wrap-luks.nix
@@ -0,0 +1,35 @@
+{ vmTools
+, runCommand
+, utillinux
+, cryptsetup
+, kmod
+}:
+
+fileSystem:
+
+vmTools.runInLinuxVM (runCommand "wrap-luks"
+  {
+    FILE_SYSTEM=fileSystem;
+
+    nativeBuildInputs = [ utillinux cryptsetup kmod ];
+    __impure = true;
+  }
+  ''
+    BLOCKS=$(du -B 512 $(realpath $FILE_SYSTEM) | cut -d $'\t' -f1)
+
+    modprobe loop
+
+    rmdir $out
+    fallocate -x -l $(( 512 * ($BLOCKS + 4096) )) $out
+
+    # A Nix way to change the passphrase is purposely not added,
+    # as the passphrase will be added to the /nix/store.
+    # Instead, you can change the passphrase once the image is built.
+    # See: https://askubuntu.com/a/384936
+    cryptsetup luksFormat $out <<< PASSPHRASE
+    cryptsetup luksOpen $out cryptbackup <<< PASSPHRASE
+
+    dd if=$FILE_SYSTEM of=/dev/mapper/cryptbackup bs=512
+
+    cryptsetup luksClose cryptbackup
+  '')
