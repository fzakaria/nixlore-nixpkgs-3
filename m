From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vbox module: add option to specify amount of memory to the qemu instance
Date: Mon, 22 Jun 2015 16:37:34 +0000
Message-ID: <8462.patch.a2075bd13de4@nixpkgs.nixlore.dev>
In-Reply-To: <8462@nixpkgs.nixlore.dev>
References: <8462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8462/commits/a2075bd13de4b6a57988d95c19296c2250672fc3
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 0f0c514f3f57..979ee4565619 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -27,6 +27,13 @@ in {
           the created image.
         '';
       };
+      baseImageQemuMem = mkOption {
+        type = types.int;
+        default = 768;
+        description = ''
+          Amount of megabytes in memory assigned to the QEMU instance.
+        '';
+      };
       baseImageQemuOpts = mkOption {
         type = types.lines;
         default = "";
@@ -62,7 +69,7 @@ in {
     system.build.virtualBoxImage =
       pkgs.vmTools.runInLinuxVM (
         pkgs.runCommand "virtualbox-image"
-          { memSize = 768;
+          { memSize = cfg.baseImageQemuMem;
             preVM =
               ''
                 mkdir $out
