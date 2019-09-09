From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/tests: add buildkite-agents test
Date: Mon, 09 Sep 2019 20:31:36 +0000
Message-ID: <68378.patch.384b05a81bbb@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/384b05a81bbb83f50d674468867131c11d437d81
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/buildkite-agents.nix | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/tests/buildkite-agents.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 60762de76d33..2a04bef1687e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -35,6 +35,7 @@ in
   boot-stage1 = handleTest ./boot-stage1.nix {};
   borgbackup = handleTest ./borgbackup.nix {};
   buildbot = handleTest ./buildbot.nix {};
+  buildkite-agents = handleTest ./buildkite-agents.nix {};
   cadvisor = handleTestOn ["x86_64-linux"] ./cadvisor.nix {};
   cassandra = handleTest ./cassandra.nix {};
   ceph = handleTestOn ["x86_64-linux"] ./ceph.nix {};
diff --git a/nixos/tests/buildkite-agents.nix b/nixos/tests/buildkite-agents.nix
new file mode 100644
index 000000000000..83ed29cb68de
--- /dev/null
+++ b/nixos/tests/buildkite-agents.nix
@@ -0,0 +1,28 @@
+import ./make-test.nix ({ lib, ... } : {
+  name = "buildkite-agents";
+  meta = with lib.maintainers; {
+    maintainers = [ earvstedt ];
+  };
+
+  machine = { pkgs, ... }: {
+    services.buildkite-agents = {
+      foo = {
+        extraConfig = "debug=true";
+        hooks.environment = "export SECRET_VAR=`head -1 /run/keys/secret`";
+        tokenPath = (pkgs.writeText "my-token" "1234");
+      };
+      bar = {
+        sshKeyPath = (import ./ssh-keys.nix pkgs).snakeOilPrivateKey;
+        tokenPath = (pkgs.writeText "my-token" "5678");
+      };
+    };
+  };
+
+  testScript = ''
+    # we can't wait on the unit to start up, as we obviously can't connect to buildkite,
+    # but we can look whether files are set up correctly
+    $machine->waitForFile("/var/lib/buildkite-foo/buildkite-agent.cfg");
+    $machine->waitForFile("/var/lib/buildkite-bar/buildkite-agent.cfg");
+    $machine->waitForFile("/var/lib/buildkite-bar/.ssh/id_rsa");
+  '';
+})
