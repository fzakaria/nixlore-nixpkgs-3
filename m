From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] nixos/tests/printing-firefox-remote: init
Date: Sat, 12 Dec 2026 15:20:08 +0000
Message-ID: <601400.patch.9208cba9ad54@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9208cba9ad5432ae13f4adffb9de9173d8a9c60d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152008.HsgtoWu4lhXtKEW6M-vlVQoNA_7L62i4Lv1azmxBjVo@z>

This test currently fails if cups is built with openssl instead of
gnutls. See https://github.com/NixOS/nixpkgs/pull/599589.
---
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/printing-firefox-remote.nix | 82 +++++++++++++++++++++++++
 pkgs/by-name/cu/cups/package.nix        |  1 +
 3 files changed, 84 insertions(+)
 create mode 100644 nixos/tests/printing-firefox-remote.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f1b960d3039..d1cd9a652d06 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1551,6 +1551,7 @@ in
   prefect = runTest ./prefect.nix;
   pretalx = runTest ./web-apps/pretalx.nix;
   pretix = runTest ./web-apps/pretix.nix;
+  printing-firefox-remote = runTest ./printing-firefox-remote.nix;
   printing-service = runTest {
     imports = [ ./printing.nix ];
     _module.args.testName = "printing-service";
diff --git a/nixos/tests/printing-firefox-remote.nix b/nixos/tests/printing-firefox-remote.nix
new file mode 100644
index 000000000000..9e01270e6b8b
--- /dev/null
+++ b/nixos/tests/printing-firefox-remote.nix
@@ -0,0 +1,82 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+
+{
+  name = "printing-firefox-remote";
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      kafu-densha
+    ];
+  };
+
+  nodes = {
+    server = { ... }: {
+      services.printing = {
+        enable = true;
+        stateless = true;
+        startWhenNeeded = false;
+        openFirewall = true;
+        defaultShared = true;
+        allowFrom = [ "all" ];
+        listenAddresses = [ "*:631" ];
+      };
+
+      hardware.printers = {
+        ensurePrinters = [
+          {
+            name = "test-printer";
+            model = "raw";
+            deviceUri = "file:/dev/null";
+          }
+        ];
+      };
+    };
+
+    client = { ... }: {
+      imports = [
+        ./common/x11.nix
+      ];
+
+      environment.etc = {
+        "cups/lpoptions".text = "Default test-printer";
+        "cups/client.conf".text = ''
+          ServerName server
+          Encryption Always
+        '';
+      };
+    };
+  };
+
+  enableOCR = true;
+
+  testScript =
+    let
+      testFile = pkgs.writeText "test.txt" ''
+        test print
+        test
+      '';
+    in
+    ''
+      start_all()
+
+      server.wait_for_unit("cups.service")
+      server.wait_for_open_port(631)
+
+      client.wait_for_x()
+      client.execute(
+        "xterm -e '${lib.getExe pkgs.firefox} ${testFile}' >&2 &"
+      )
+      client.wait_for_window("Firefox")
+
+      client.wait_for_text("test print")
+      client.send_key("ctrl-p")
+      client.wait_for_text("test-printer")
+      client.send_key("ret")
+
+      server.wait_until_succeeds('journalctl --grep "Job completed" -u cups', timeout=20)
+    '';
+}
diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index eab3805595ce..adc4a005e3bc 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
       printing-socket
       printing-service-notcp
       printing-socket-notcp
+      printing-firefox-remote
       ;
 
     pkg-config = testers.hasPkgConfigModules {
