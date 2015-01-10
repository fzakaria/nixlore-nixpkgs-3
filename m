From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/virtualbox: Disable hardening for now.
Date: Sat, 10 Jan 2015 15:15:00 +0000
Message-ID: <5690.patch.c141582aafe1@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/c141582aafe1429a8d05f875cfb473492ab6acbe
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should display a big fat warning that people can hardly miss until
we have fixed the issues with the host-only-interfaces that persist when
hardining is enabled.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(cherry picked from commit 5d67b17901ff2c9a18647bd9453c6b0d4294b875)
---
 nixos/modules/programs/virtualbox-host.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/virtualbox-host.nix b/nixos/modules/programs/virtualbox-host.nix
index 9b0446c1047c..f4c6b7587bda 100644
--- a/nixos/modules/programs/virtualbox-host.nix
+++ b/nixos/modules/programs/virtualbox-host.nix
@@ -35,7 +35,7 @@ in
 
     enableHardening = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = ''
         Enable hardened VirtualBox, which ensures that only the binaries in the
         system path get access to the devices exposed by the kernel modules
@@ -54,6 +54,13 @@ in
     boot.extraModulePackages = [ virtualbox ];
     environment.systemPackages = [ virtualbox ];
 
+    warnings = singleton (
+      "Hardening is currently disabled for VirtualBox, because of some " +
+      "issues in conjunction with host-only-interfaces. If you don't use " +
+      "hostonlyifs, it's strongly recommended to set " +
+      "`services.virtualboxHost.enableHardening = true'!"
+    );
+
     security.setuidOwners = let
       mkVboxStub = program: {
         inherit program;
