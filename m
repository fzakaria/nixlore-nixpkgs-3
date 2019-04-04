From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/pdns-recursor: add
Date: Thu, 04 Apr 2019 18:47:41 +0000
Message-ID: <58982.patch.d8445c9925bc@nixpkgs.nixlore.dev>
In-Reply-To: <58982@nixpkgs.nixlore.dev>
References: <58982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58982/commits/d8445c9925bc4c62a104fffef43065264d7d1c4f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/pdns-recursor.nix | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 nixos/tests/pdns-recursor.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d47ebd4a51c7..b366f019f6e0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -223,6 +223,7 @@ in
   syncthing-relay = handleTest ./syncthing-relay.nix {};
   systemd = handleTest ./systemd.nix {};
   systemd-confinement = handleTest ./systemd-confinement.nix {};
+  pdns-recursor = handleTest ./pdns-recursor.nix {};
   taskserver = handleTest ./taskserver.nix {};
   telegraf = handleTest ./telegraf.nix {};
   tomcat = handleTest ./tomcat.nix {};
diff --git a/nixos/tests/pdns-recursor.nix b/nixos/tests/pdns-recursor.nix
new file mode 100644
index 000000000000..fb24cfc72f14
--- /dev/null
+++ b/nixos/tests/pdns-recursor.nix
@@ -0,0 +1,12 @@
+import ./make-test.nix ({ pkgs, lib, ... }: {
+  name = "powerdns";
+
+  nodes.server = { ... }: {
+    services.pdns-recursor.enable = true;
+  };
+
+  testScript = ''
+    $server->waitForUnit("pdns-recursor");
+    $server->succeed("echo | ${lib.getBin pkgs.netcat}/bin/nc -v localhost 53")
+  '';
+})
