From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/virtualbox: Fix warning on enableHardening.
Date: Sat, 17 Jan 2015 10:39:00 +0000
Message-ID: <5811.patch.40e3672258f0@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/40e3672258f0839ba3f4e49eaf2195318ca9bffe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning was displayed whenever services.virtualboxHost.enable was
true, but if people were to enable hardening, they'd still get that
annoying message.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(cherry picked from commit e36bec661c2dae4c306867fa58faea833806af52)
---
 nixos/modules/programs/virtualbox-host.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/virtualbox-host.nix b/nixos/modules/programs/virtualbox-host.nix
index dd6fbad48689..c6abc9ddf894 100644
--- a/nixos/modules/programs/virtualbox-host.nix
+++ b/nixos/modules/programs/virtualbox-host.nix
@@ -54,12 +54,12 @@ in
     boot.extraModulePackages = [ virtualbox ];
     environment.systemPackages = [ virtualbox ];
 
-    warnings = singleton (
+    warnings = mkIf (!cfg.enableHardening) (singleton (
       "Hardening is currently disabled for VirtualBox, because of some " +
       "issues in conjunction with host-only-interfaces. If you don't use " +
       "hostonlyifs, it's strongly recommended to set " +
       "`services.virtualboxHost.enableHardening = true'!"
-    );
+    ));
 
     security.setuidOwners = let
       mkVboxStub = program: {
