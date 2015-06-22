From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vbox module: option to add qemu parameters for image
Date: Mon, 22 Jun 2015 16:37:33 +0000
Message-ID: <8462.patch.125333c9d5df@nixpkgs.nixlore.dev>
In-Reply-To: <8462@nixpkgs.nixlore.dev>
References: <8462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8462/commits/125333c9d5dfa2499c8b5cd034d8a20e13a5820f
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/virtualbox-image.nix       | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 3e1429faa14a..0f0c514f3f57 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -27,6 +27,25 @@ in {
           the created image.
         '';
       };
+      baseImageQemuOpts = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          -virtfs local,path=/home,security_model=none,mount_tag=home \
+          -virtfs local,path=/boot,security_model=none,mount_tag=boot
+        '';
+        description = ''
+          Additional options to the QEMU instance where the image will be
+          built. This is useful in conjunction with baseImagePreUnmountHook.
+          A backslash must be given at the end of a line if a new line
+          follows, see the example.
+
+          If a directory is provided by adding a -virtfs option one can mount
+          it with `mount -t 9p shared /fs/foo -o
+          trans=virtio,version=9p2000.L,msize=262144,cache=loose`. Here `shared`
+          is the `mount_tag`.
+        '';
+      };
       preExportOVAHook = mkOption {
         type = types.lines;
         default = "";
@@ -60,6 +79,7 @@ in {
             buildInputs = [ pkgs.utillinux pkgs.perl ];
             exportReferencesGraph =
               [ "closure" config.system.build.toplevel ];
+            QEMU_OPTS = cfg.baseImageQemuOpts;
           }
           ''
             # Create a single / partition.
