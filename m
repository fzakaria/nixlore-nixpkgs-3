From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] users-groups: add test for environment.skel option
Date: Tue, 28 Jan 2020 00:58:01 +0000
Message-ID: <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648/commits/f894883d9d091afbe9e693f5ee840c7ef6ca312c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/environment-skel.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/tests/environment-skel.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 33c6441dbc80..34d34866b5a6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -83,6 +83,7 @@ in
   ejabberd = handleTest ./xmpp/ejabberd.nix {};
   elk = handleTestOn ["x86_64-linux"] ./elk.nix {};
   env = handleTest ./env.nix {};
+  environmentSkel = handleTest ./environment-skel.nix {};
   etcd = handleTestOn ["x86_64-linux"] ./etcd.nix {};
   etcd-cluster = handleTestOn ["x86_64-linux"] ./etcd-cluster.nix {};
   fancontrol = handleTest ./fancontrol.nix {};
diff --git a/nixos/tests/environment-skel.nix b/nixos/tests/environment-skel.nix
new file mode 100644
index 000000000000..0081e0abbda9
--- /dev/null
+++ b/nixos/tests/environment-skel.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "environment-skel";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ mkg20001 ];
+  };
+
+  nodes = {
+    machine = { config, lib, pkgs, ... }: {
+      users.users.testuser = {
+        isNormalUser = true;
+        home = "/home/testuser";
+        createHome = true;
+      };
+
+      environment.etc.skel.source = pkgs.runCommand "homecontent" {} ''
+        mkdir -p $out/new-directory
+        touch $out/new-file
+      '';
+    };
+  };
+
+  testScript = {nodes, ...}: ''
+    machine.start()
+    machine.wait_for_unit("default.target")
+
+    machine.succeed("test -d /home/testuser/new-directory")
+    machine.succeed("test -f /home/testuser/new-file")
+  '';
+})
