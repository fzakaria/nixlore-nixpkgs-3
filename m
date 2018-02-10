From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/55] vms module: hide store option
Date: Sat, 10 Feb 2018 22:15:23 +0000
Message-ID: <34823.patch.f482dbe1321a@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/f482dbe1321ac8bc1ebf7b3b8f5d6e0ecd8890f2
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 997fe319d8cc..8c79ea1cc82b 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -72,10 +72,11 @@ let
         description = "Number of cores available to this VM.";
       };
 
-      # TODO: hide this option as it's not oriented towards end-user
       store = mkOption {
         type = types.path;
-        description = "Path to the store of the VM. DO NOT SET.";
+        internal = true;
+        visible = false;
+        description = "Path to the store of the VM.";
       };
 
       config = mkOption {
