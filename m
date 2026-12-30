From: "jack" <jack@non.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/rktpb: init
Date: Wed, 30 Dec 2026 09:28:53 +0000
Message-ID: <609355.patch.6b38d41c0764@nixpkgs.nixlore.dev>
In-Reply-To: <609355@nixpkgs.nixlore.dev>
References: <609355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609355/commits/6b38d41c0764d8630dc9ca9de79eda12ecba2a87
X-GitHub-Login: JackeyDragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230092853.NQFJzQphxGPNLzsLwtGbhNsw95mjA-5Wxn0rWZKLsrI@z>

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/rktpb.nix             | 45 +++++++++++++++++++++++++++++++
 pkgs/by-name/rk/rktpb/package.nix |  5 ++++
 3 files changed, 51 insertions(+)
 create mode 100644 nixos/tests/rktpb.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..8dfa3a8c72b5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1661,6 +1661,7 @@ in
     ];
     rancherDistro = "rke2";
   };
+  rktpb = runTest ./rktpb.nix;
   rkvm = handleTest ./rkvm { };
   rmfakecloud = runTest ./rmfakecloud.nix;
   rnsd = runTest ./networking/rnsd.nix;
diff --git a/nixos/tests/rktpb.nix b/nixos/tests/rktpb.nix
new file mode 100644
index 000000000000..89908c97a663
--- /dev/null
+++ b/nixos/tests/rktpb.nix
@@ -0,0 +1,45 @@
+{ lib, ... }:
+
+{
+  name = "rktpb";
+  meta.maintainers = with lib.maintainers; [ JackeyDragon ];
+
+  nodes.machine = {
+    services.rktpb.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("rktpb.service")
+    machine.wait_for_open_port(6900)
+
+    with subtest("Homepage"):
+        machine.succeed("curl -fsS http://127.0.0.1:6900/")
+
+    with subtest("Web interface"):
+        machine.succeed("curl -fsS http://127.0.0.1:6900/web")
+
+    with subtest("Create paste"):
+        url = machine.succeed(
+            "curl -fsS --data-binary 'ma boiiiiiiiii' http://127.0.0.1:6900/"
+        ).strip()
+        assert url.startswith("http://127.0.0.1:6900/")
+
+    with subtest("Retrieve paste"):
+        content = machine.succeed(f"curl -fsS {url}")
+        assert content == "ma boiiiiiiiii"
+
+    with subtest("Persistence"):
+        machine.succeed("systemctl restart rktpb.service")
+        machine.wait_for_unit("rktpb.service")
+        machine.wait_for_open_port(6900)
+        content = machine.succeed(f"curl -fsS {url}")
+        assert content == "ma boiiiiiiiii"
+
+    with subtest("Delete paste"):
+        machine.succeed(f"curl -fsS -X DELETE {url}")
+        status = machine.succeed(
+            f"curl -sS -o /dev/null -w '%{{http_code}}' {url}"
+        )
+        assert status == "404"
+  '';
+}
diff --git a/pkgs/by-name/rk/rktpb/package.nix b/pkgs/by-name/rk/rktpb/package.nix
index 65830ea4b510..a27ac8fc3d44 100644
--- a/pkgs/by-name/rk/rktpb/package.nix
+++ b/pkgs/by-name/rk/rktpb/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage {
@@ -32,6 +33,10 @@ rustPlatform.buildRustPackage {
   '';
   cargoLock.lockFile = ./Cargo.lock;
 
+  passthru.tests = {
+    inherit (nixosTests) rktpb;
+  };
+
   meta = {
     description = "Rocket Powered Pastebin";
     homepage = "https://github.com/SergioBenitez/rktpb";
