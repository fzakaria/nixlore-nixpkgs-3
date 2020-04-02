From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/languagetool: added test
Date: Thu, 02 Apr 2020 15:14:59 +0000
Message-ID: <84115.patch.27f300a22074@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/27f300a22074cb3d96f51442a9344aa3dde0ce9d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asd
---
 nixos/tests/langtool.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 nixos/tests/langtool.nix

diff --git a/nixos/tests/langtool.nix b/nixos/tests/langtool.nix
new file mode 100644
index 000000000000..644a675d915e
--- /dev/null
+++ b/nixos/tests/langtool.nix
@@ -0,0 +1,15 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+  {
+    name = "languagetool-http";
+    machine = {
+      services.languageToolHttp.enable = true;
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+    testScript = ''
+      machine.start()
+      machine.wait_for_open_port(8081)
+      machine.succeed('curl -d "language=en-US" -d "text=a simple test" http://localhost:8081/v2/check')
+    '';
+  })
