From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests: add predictable-interface-names.nix
Date: Fri, 26 Jan 2018 20:09:43 +0000
Message-ID: <34305.patch.3a30feab3f4e@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305/commits/3a30feab3f4e26754927f0b4d333022bef650fa1
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 nixos/tests/predictable-interface-names.nix

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
new file mode 100644
index 000000000000..ba92f7fa835d
--- /dev/null
+++ b/nixos/tests/predictable-interface-names.nix
@@ -0,0 +1,16 @@
+{ system ? builtins.currentSystem }:
+with import ../lib/testing.nix { inherit system; };
+let testWhenSetTo = status:
+makeTest {
+  name = "predictableInterfaceNames-${if status then "true" else "false"}";
+
+  machine = { config, pkgs, ... }: {
+    networking.usePredictableInterfaceNames = pkgs.stdenv.lib.mkForce status;
+  };
+
+  testScript = ''
+    print $machine->succeed("ip link show ${if status then "ens3" else "eth0"}");
+    print $machine->fail("ip link show ${if status then "eth0" else "ens3"}");
+  '';
+}; in
+map testWhenSetTo [ true false ]
