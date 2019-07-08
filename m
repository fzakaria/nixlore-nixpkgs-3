From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/run:Added boot.runOnTmpfs option
Date: Mon, 08 Jul 2019 17:26:58 +0000
Message-ID: <64452.patch.cc88805b7ea9@nixpkgs.nixlore.dev>
In-Reply-To: <64452@nixpkgs.nixlore.dev>
References: <64452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64452/commits/cc88805b7ea97b5edb983febc3c582dde7bd54c4
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/run.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 nixos/modules/system/boot/run.nix

diff --git a/nixos/modules/system/boot/run.nix b/nixos/modules/system/boot/run.nix
new file mode 100644
index 000000000000..5bb4f00a7e3b
--- /dev/null
+++ b/nixos/modules/system/boot/run.nix
@@ -0,0 +1,41 @@
+{ config, lib, ... }:
+
+with lib;
+
+{
+
+  ###### interface
+
+  options = {
+
+    #TODO:investigate how not to break /run/current-system
+    # boot.cleanRunDir = mkOption {
+    #   type = types.bool;
+    #   default = false;
+    #   description = ''
+    #     Whether to delete all files in <filename>/run</filename> during boot.
+    #   '';
+    # };
+    boot.runOnTmpfs = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+         Whether to mount a tmpfs on <filename>/run</filename> during boot.
+      '';
+    };
+
+  };
+
+  ###### implementation
+
+  config = {
+
+    fileSystems."/run" = mkIf config.boot.runOnTmpfs {
+      fsType="tmpfs";
+    };
+
+    # systemd.tmpfiles.rules = optional config.boot.cleanRunDir "D! /run 1777 root root";
+
+  };
+
+}
