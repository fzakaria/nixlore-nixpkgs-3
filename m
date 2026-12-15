From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/hans: disable the kernel's echo replies only while the server runs
Date: Tue, 15 Dec 2026 18:48:30 +0000
Message-ID: <602901.patch.77611d4fc736@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/77611d4fc7369c7abea2e0fd460c6e4a0e51c941
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184830.OeFQcdbbEsAgqn3MaSIqbJ9nEo2MsCi_72pNIjVfOGo@z>

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 46 ++++++++++++++++------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a3085364ec35..5e6f4a2b1d6c 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -94,6 +94,24 @@ let
     UMask = "0077";
   };
 
+  echoIgnoreState = "/run/hans-icmp-echo-ignore-all";
+
+  disableEchoReplies = pkgs.writeShellScript "hans-disable-echo-replies" ''
+    set -e
+    value=$(${pkgs.procps}/bin/sysctl -n net.ipv4.icmp_echo_ignore_all)
+    echo "$value" > ${echoIgnoreState}
+    ${pkgs.procps}/bin/sysctl -q -w net.ipv4.icmp_echo_ignore_all=1
+  '';
+
+  restoreEchoReplies = pkgs.writeShellScript "hans-restore-echo-replies" ''
+    set -e
+    if [ -f ${echoIgnoreState} ]; then
+      ${pkgs.procps}/bin/sysctl -q -w \
+        net.ipv4.icmp_echo_ignore_all="$(${pkgs.coreutils}/bin/cat ${echoIgnoreState})"
+      ${pkgs.coreutils}/bin/rm ${echoIgnoreState}
+    fi
+  '';
+
   deprecatedExtraConfig = path: "${path}.extraConfig is deprecated, use ${path}.extraArgs instead.";
 in
 {
@@ -161,7 +179,7 @@ in
           default = false;
           description = ''
             Whether Hans answers ordinary pings in place of the kernel. The
-            kernel's echo replies are turned off.
+            kernel's echo replies are turned off while the server runs.
           '';
         };
 
@@ -186,10 +204,6 @@ in
         lib.filterAttrs (_: client: client.extraConfig != "") cfg.clients
       );
 
-    boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToPings {
-      "net.ipv4.icmp_echo_ignore_all" = 1;
-    };
-
     boot.kernelModules = [ "tun" ];
 
     systemd.services =
@@ -211,13 +225,21 @@ in
           description = "Hans server";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          serviceConfig = serviceConfig cfg.server.passwordFile (
-            [
-              "-s"
-              cfg.server.network
-            ]
-            ++ lib.optional cfg.server.respondToPings "-r"
-          ) cfg.server.extraArgs cfg.server.extraConfig;
+          serviceConfig =
+            serviceConfig cfg.server.passwordFile (
+              [
+                "-s"
+                cfg.server.network
+              ]
+              ++ lib.optional cfg.server.respondToPings "-r"
+            ) cfg.server.extraArgs cfg.server.extraConfig
+            # While Hans answers pings, the kernel must not answer them too.
+            # The previous setting is restored when the server stops, also
+            # after a crash. "+" runs these as root, outside the sandbox.
+            // lib.optionalAttrs cfg.server.respondToPings {
+              ExecStartPre = "+${disableEchoReplies}";
+              ExecStopPost = "+${restoreEchoReplies}";
+            };
         };
       };
   };
