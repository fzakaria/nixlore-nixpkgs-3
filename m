From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos boot test: replace pythonDict with toJSON
Date: Mon, 11 Nov 2019 19:09:24 +0000
Message-ID: <73241.patch.08e2b5bc5225@nixpkgs.nixlore.dev>
In-Reply-To: <73241@nixpkgs.nixlore.dev>
References: <73241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73241/commits/08e2b5bc5225967aa1715ae6d4c9735f29ff73a4
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index c5040f3b31fb..3397f0f8e036 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -17,11 +17,11 @@ let
         ];
     }).config.system.build.isoImage;
 
-  pythonDict = params: "\n    {\n        ${concatStringsSep ",\n        " (mapAttrsToList (name: param: "\"${name}\": \"${param}\"") params)},\n    }\n";
-
   makeBootTest = name: extraConfig:
     let
-      machineConfig = pythonDict ({ qemuFlags = "-m 768"; } // extraConfig);
+      machineConfig = builtins.toJSON ({
+        qemuFlags = "-m 768";
+      } // extraConfig);
     in
       makeTest {
         inherit iso;
@@ -29,7 +29,10 @@ let
         nodes = { };
         testScript =
           ''
-            machine = create_machine(${machineConfig})
+            import json
+
+            config = """${machineConfig}"""
+            machine = create_machine(json.loads(config))
             machine.start()
             machine.wait_for_unit("multi-user.target")
             machine.succeed("nix verify -r --no-trust /run/current-system")
@@ -60,7 +63,7 @@ let
           config.system.build.netbootIpxeScript
         ];
       };
-      machineConfig = pythonDict ({
+      machineConfig = builtins.toJSON ({
         qemuFlags = "-boot order=n -m 2000";
         netBackendArgs = "tftp=${ipxeBootDir},bootfile=netboot.ipxe";
       } // extraConfig);
@@ -69,7 +72,10 @@ let
         name = "boot-netboot-" + name;
         nodes = { };
         testScript = ''
-            machine = create_machine(${machineConfig})
+            import json
+
+            config = """${machineConfig}"""
+            machine = create_machine(json.loads(config))
             machine.start()
             machine.wait_for_unit("multi-user.target")
             machine.shutdown()
