From: "Woeter" <skippedlead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: include IPv6 addresses in /etc/hosts
Date: Mon, 21 Dec 2026 16:36:22 +0000
Message-ID: <605608.patch.bd3706e85391@nixpkgs.nixlore.dev>
In-Reply-To: <605608@nixpkgs.nixlore.dev>
References: <605608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605608/commits/bd3706e8539126a9758473832027b99d44b630ca
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 3 +++
 nixos/tests/containers-bridge.nix                 | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 38ad97bba12e..8da88fa357c0 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1230,6 +1230,9 @@ in
             optionalString (cfg.localAddress != null) ''
               ${head (splitString "/" cfg.localAddress)} ${name}.containers
             ''
+            + optionalString (cfg.localAddress6 != null) ''
+              ${head (splitString "/" cfg.localAddress6)} ${name}.containers
+            ''
           ) config.containers
         );
 
diff --git a/nixos/tests/containers-bridge.nix b/nixos/tests/containers-bridge.nix
index 0f2278d1cbad..c3feb724c5c8 100644
--- a/nixos/tests/containers-bridge.nix
+++ b/nixos/tests/containers-bridge.nix
@@ -105,7 +105,11 @@ in
             f"curl --fail --connect-timeout 2 http://{ip}/ > /dev/null",
             f"curl --fail --connect-timeout 2 http://[{ip6}]/ > /dev/null",
         )
-
+    with subtest("Container hostname mappings"):
+        machine.succeed(
+            f"grep -Fx '{ip} webserver.containers' /etc/hosts",
+            f"grep -Fx '{ip6} webserver.containers' /etc/hosts",
+        )
     # Destroying a declarative container should fail.
     machine.fail("nixos-container destroy webserver")
   '';
