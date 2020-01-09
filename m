From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixosTests.loolwsd: init
Date: Thu, 09 Jan 2020 18:02:14 +0000
Message-ID: <77383.patch.439003a47b2f@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/439003a47b2fb3f6f5f3cb299d34c3a6c473cf53
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/loolwsd.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 nixos/tests/loolwsd.nix

diff --git a/nixos/tests/loolwsd.nix b/nixos/tests/loolwsd.nix
new file mode 100644
index 000000000000..d0d49db29d09
--- /dev/null
+++ b/nixos/tests/loolwsd.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, ...}:
+{
+  name = "loolwsd";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ mmilata srk pacman99 ];
+  };
+
+  machine = { ... }:
+  {
+    services.loolwsd = {
+      enable = true;
+    };
+
+    virtualisation.diskSize = 3 * 1024;
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("loolwsd.service")
+    # XXX:
+    machine.succeed("sleep 1m")
+    print(machine.succeed("curl -v http://[::1]:9980/hosting/discovery"))
+  '';
+})
