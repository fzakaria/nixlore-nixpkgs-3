From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/epmd: add socket activation test
Date: Tue, 29 Dec 2026 20:49:57 +0000
Message-ID: <609107.patch.b8d1ec308ff0@nixpkgs.nixlore.dev>
In-Reply-To: <609107@nixpkgs.nixlore.dev>
References: <609107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609107/commits/b8d1ec308ff0c0c4b4efbbf97bd84a5c17447c8f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.8.14
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/epmd.nix      | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 nixos/tests/epmd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..d9944ca3b10a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -629,6 +629,7 @@ in
     imports = [ ./envoy.nix ];
     _module.args.envoyPackage = pkgs.envoy-bin;
   };
+  epmd = runTest ./epmd.nix;
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
   ersatztv = runTest ./ersatztv.nix;
diff --git a/nixos/tests/epmd.nix b/nixos/tests/epmd.nix
new file mode 100644
index 000000000000..d7784b72b970
--- /dev/null
+++ b/nixos/tests/epmd.nix
@@ -0,0 +1,11 @@
+{
+  name = "epmd";
+
+  nodes.machine.services.epmd.enable = true;
+
+  testScript = { nodes, ... }: ''
+    machine.wait_for_unit("epmd.socket")
+    machine.succeed("${nodes.machine.services.epmd.package}/bin/epmd -names | grep -Fx 'epmd: up and running on port 4369 with data:'")
+    machine.wait_for_unit("epmd.service")
+  '';
+}
