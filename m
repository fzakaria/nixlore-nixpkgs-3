From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add tests for pkgs.nixos and pkgs.nixosTest
Date: Tue, 02 Oct 2018 20:44:58 +0000
Message-ID: <47684.patch.933c95c0f409@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684/commits/933c95c0f40973bd72f1e46767d001a8f1860f40
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix                 |  2 ++
 pkgs/test/nixos-functions/default.nix | 32 +++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/test/nixos-functions/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 24948ce9aa4e..9315595f8eca 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -30,5 +30,7 @@ with pkgs;
 
   cross = callPackage ./cross {};
 
+  nixos-functions = callPackage ./nixos-functions {};
+
   patch-shebangs = callPackage ./patch-shebangs {};
 }
diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
new file mode 100644
index 000000000000..3f345152539c
--- /dev/null
+++ b/pkgs/test/nixos-functions/default.nix
@@ -0,0 +1,32 @@
+{ pkgs, lib, stdenv, ... }:
+
+lib.optionalAttrs stdenv.hostPlatform.isLinux (
+  pkgs.recurseIntoAttrs {
+
+    nixos-test = (pkgs.nixos {
+      boot.loader.grub.enable = false;
+      fileSystems."/".device = "/dev/null";
+    }).toplevel;
+
+    nixosTest-test = let
+      # extend pkgs with an extra overlay to make sure pkgs is passed along properly to machines.
+      altPkgs = pkgs.extend (self: super: {
+        # To test pkgs in machine
+        hello_s9e8ghsi = self.hello;
+        # To test lib in test
+        lib = super.lib // { testSubject_dohra8w = "nixosTest"; };
+        # To test pkgs in test
+        dash-test_ny3dseg = "-test";
+       });
+    in altPkgs.nixosTest ({ lib, pkgs, ... }: {
+      name = "${lib.testSubject_dohra8w}${pkgs.dash-test_ny3dseg}"; # These would fail if it's the wrong pkgs or lib
+      machine = { pkgs, ... }: {
+        environment.systemPackages = [ pkgs.hello_s9e8ghsi ];
+      };
+      testScript = ''
+        $machine->succeed("hello");
+      '';
+    });
+
+  }
+)
