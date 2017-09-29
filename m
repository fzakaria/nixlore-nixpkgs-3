From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bcc: init module
Date: Fri, 29 Sep 2017 16:14:51 +0000
Message-ID: <29933.patch.1e32fe342abb@nixpkgs.nixlore.dev>
In-Reply-To: <29933@nixpkgs.nixlore.dev>
References: <29933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29933/commits/1e32fe342abb8988d5576c9bdebe4a68af36807f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks trival, but it is easy to make the mistake
to add linuxPackages.bcc to systemPackages,
which breaks if the not the default kernel is used.

(cherry picked from commit 44b6a1509daf214d292dadafaedf8fea994c12a5)
---
 nixos/modules/module-list.nix  | 1 +
 nixos/modules/programs/bcc.nix | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 nixos/modules/programs/bcc.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5a7851e953b5..4d3ab8a39ed7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -73,6 +73,7 @@
   ./programs/adb.nix
   ./programs/atop.nix
   ./programs/bash/bash.nix
+  ./programs/bcc.nix
   ./programs/blcr.nix
   ./programs/browserpass.nix
   ./programs/cdemu.nix
diff --git a/nixos/modules/programs/bcc.nix b/nixos/modules/programs/bcc.nix
new file mode 100644
index 000000000000..3522ab22fa8e
--- /dev/null
+++ b/nixos/modules/programs/bcc.nix
@@ -0,0 +1,9 @@
+{ config, lib, pkgs, ... }:
+{
+  options.programs.bcc.enable = lib.mkEnableOption "bcc";
+
+  config = lib.mkIf config.programs.bcc.enable {
+    environment.systemPackages = [ config.boot.kernelPackages.bcc ];
+    boot.extraModulePackages = [ config.boot.kernelPackages.bcc ];
+  };
+}
