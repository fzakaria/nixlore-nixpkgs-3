From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests: added fcron modularServices tes
Date: Sun, 13 Dec 2026 11:35:15 +0000
Message-ID: <601807.patch.87d134cfe571@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/87d134cfe57100d4d527d4f2cec4e83870649c9a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/fcron-modular.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/tests/fcron-modular.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9e98eafb580d..f5b773181c6b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -647,6 +647,7 @@ in
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
   fcitx5 = runTest ./fcitx5;
   fcron = runTest ./fcron.nix;
+  fcron-modular = runTest ./fcron-modular.nix;
   fedimintd = runTest ./fedimintd.nix;
   feishin = handleTest ./feishin { };
   ferm = runTest ./ferm.nix;
diff --git a/nixos/tests/fcron-modular.nix b/nixos/tests/fcron-modular.nix
new file mode 100644
index 000000000000..8709ba3742c7
--- /dev/null
+++ b/nixos/tests/fcron-modular.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+{
+  _class = "nixosTest";
+  name = "fcron-modular";
+  meta.maintainers = [ lib.maintainers.guelakais ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      users.users.fcron = {
+        isSystemUser = true;
+        group = "fcron";
+        home = "/var/spool/fcron";
+      };
+      users.groups.fcron = { };
+
+      system.services.fcron = {
+        imports = [ pkgs.fcron.services.default ];
+        fcron.systab = ''
+          @ 5s touch /tmp/fcron-executed
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("fcron.service")
+    machine.wait_until_succeeds("test -e /tmp/fcron-executed")
+  '';
+}
