From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests: declarative netns creation in wireguard tests
Date: Fri, 18 Oct 2019 10:46:14 +0000
Message-ID: <71328.patch.d23591a50e86@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328/commits/d23591a50e8678ac388c4f9eaf93570255132bb7
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wireguard/namespaces.nix | 43 ++++++++++++++--------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/wireguard/namespaces.nix b/nixos/tests/wireguard/namespaces.nix
index 94f993d9475d..317159a2f23b 100644
--- a/nixos/tests/wireguard/namespaces.nix
+++ b/nixos/tests/wireguard/namespaces.nix
@@ -23,43 +23,42 @@ import ../make-test.nix ({ pkgs, ...} : {
     # interface should be created in the socketNamespace
     # and not moved from there
     peer0 = pkgs.lib.attrsets.recursiveUpdate node {
-      networking.wireguard.interfaces.wg0 = {
-        preSetup = ''
-          ip netns add ${socketNamespace}
-        '';
-        inherit socketNamespace;
+      networking = {
+        namespaces = [ socketNamespace ];
+        wireguard.interfaces.wg0 = {
+          inherit socketNamespace;
+        };
       };
     };
     # interface should be created in the init namespace
     # and moved to the interfaceNamespace
     peer1 = pkgs.lib.attrsets.recursiveUpdate node {
-      networking.wireguard.interfaces.wg0 = {
-        preSetup = ''
-          ip netns add ${interfaceNamespace}
-        '';
-        inherit interfaceNamespace;
+      networking = {
+        namespaces = [ interfaceNamespace ];
+        wireguard.interfaces.wg0 = {
+          inherit interfaceNamespace;
+        };
       };
     };
     # interface should be created in the socketNamespace
     # and moved to the interfaceNamespace
     peer2 = pkgs.lib.attrsets.recursiveUpdate node {
-      networking.wireguard.interfaces.wg0 = {
-        preSetup = ''
-          ip netns add ${socketNamespace}
-          ip netns add ${interfaceNamespace}
-        '';
-        inherit socketNamespace interfaceNamespace;
+      networking = {
+        namespaces = [ socketNamespace interfaceNamespace ];
+        wireguard.interfaces.wg0 = {
+          inherit socketNamespace interfaceNamespace;
+        };
       };
     };
     # interface should be created in the socketNamespace
     # and moved to the init namespace
     peer3 = pkgs.lib.attrsets.recursiveUpdate node {
-      networking.wireguard.interfaces.wg0 = {
-        preSetup = ''
-          ip netns add ${socketNamespace}
-        '';
-        inherit socketNamespace;
-        interfaceNamespace = "init";
+      networking = {
+        namespaces = [ socketNamespace ];
+        wireguard.interfaces.wg0 = {
+          inherit socketNamespace;
+          interfaceNamespace = "init";
+        };
       };
     };
   };
