From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/qemu-vm: Test for shareNixStore = false
Date: Thu, 31 Oct 2019 07:09:30 +0000
Message-ID: <72354.patch.483393db4365@nixpkgs.nixlore.dev>
In-Reply-To: <72354@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354/commits/483393db4365b9bde6f823710a41f7013c8ef574
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/qemu-private-store.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/qemu-private-store.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4eb6849cfc67..11750a020356 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -284,6 +284,7 @@ in
   prosodyMysql = handleTest ./xmpp/prosody-mysql.nix {};
   proxy = handleTest ./proxy.nix {};
   qboot = handleTestOn ["x86_64-linux" "i686-linux"] ./qboot.nix {};
+  qemu-private-store = handleTest ./qemu-private-store.nix {};
   quagga = handleTest ./quagga.nix {};
   quorum = handleTest ./quorum.nix {};
   rabbitmq = handleTest ./rabbitmq.nix {};
diff --git a/nixos/tests/qemu-private-store.nix b/nixos/tests/qemu-private-store.nix
new file mode 100644
index 000000000000..7e349c12e7a2
--- /dev/null
+++ b/nixos/tests/qemu-private-store.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+{
+  name = "qemu-private-store";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ chkno ];
+  };
+
+  nodes = {
+    shared = _: { };
+    private = _: {
+      virtualisation.shareNixStore = false;
+      virtualisation.shareExchangeDir = false;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    shared.wait_for_unit("multi-user.target")
+    private.wait_for_unit("multi-user.target")
+
+    shared.succeed("[[ $(mount | grep -c virt) -gt 0 ]]")
+    private.succeed("[[ $(mount | grep -c virt) -eq 0 ]]")
+  '';
+})
