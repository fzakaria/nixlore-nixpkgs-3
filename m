From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/hans: disable the kernel's echo replies only while the server runs
Date: Tue, 15 Dec 2026 18:48:31 +0000
Message-ID: <602901.patch.aa27856ff4f4@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/aa27856ff4f4b84910d900656ae7b5f447064521
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With respondToPings, the module disabled them for good with
boot.kernel.sysctl, so a stopped or crashed server left the host
answering no pings at all. Now the server saves the setting and
disables the replies when it starts, and restores the saved setting
when it stops. The test checks both states.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  1 +
 nixos/modules/services/networking/hans.nix    | 46 ++++++++++++++-----
 nixos/tests/hans.nix                          | 10 ++++
 3 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index bea73f780128..227f648fb17b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -58,6 +58,7 @@
 - `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
   - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase. The file is passed to the service as a systemd credential, so it only needs to be readable by root.
   - The services run as the dynamic user `hans-service` with only `CAP_NET_RAW` and `CAP_NET_ADMIN`, instead of starting as root and switching to the `hans` user.
+  - With `respondToPings`, the kernel's echo replies are now only disabled while the server runs, so the host keeps answering pings when Hans is stopped.
   - `server.ip` is renamed to `server.network`, and `server.respondToSystemPings` to `server.respondToPings`. The old names still work, with a warning.
   - `extraArgs`, a list of command-line arguments, replaces the string `extraConfig`, which still works but is deprecated.
   - The module passes the passphrase with `--passphrase-file` instead of `-p`, so it no longer appears on the command line, and no longer passes `-f`.
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index b2245767ec7d..84aa6213310e 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -96,6 +96,24 @@ let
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
@@ -163,7 +181,7 @@ in
           default = false;
           description = ''
             Whether Hans answers ordinary pings in place of the kernel. The
-            kernel's echo replies are turned off.
+            kernel's echo replies are turned off while the server runs.
           '';
         };
 
@@ -188,10 +206,6 @@ in
         lib.filterAttrs (_: client: client.extraConfig != "") cfg.clients
       );
 
-    boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToPings {
-      "net.ipv4.icmp_echo_ignore_all" = 1;
-    };
-
     boot.kernelModules = [ "tun" ];
 
     systemd.services =
@@ -213,13 +227,21 @@ in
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
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
index d0e5945ee079..1044d79fdb3e 100644
--- a/nixos/tests/hans.nix
+++ b/nixos/tests/hans.nix
@@ -12,6 +12,7 @@ in
         enable = true;
         network = "10.1.2.0";
         extraArgs = [ "-v" ];
+        respondToPings = true;
         inherit passwordFile;
       };
     };
@@ -32,6 +33,8 @@ in
 
     with subtest("the client gets an address and is reachable through the tunnel"):
         client.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.100/'", timeout=60)
+        # The server's kernel ignores pings while Hans runs, so the server
+        # pings the client.
         server.succeed("ping -c 3 -W 2 10.1.2.100")
 
     with subtest("extraArgs reach the command line"):
@@ -44,5 +47,12 @@ in
             machine.succeed(f"test $(stat -c %U /proc/{pid}) = hans-service")
             # Effective capabilities: CAP_NET_ADMIN (bit 12) and CAP_NET_RAW (bit 13).
             machine.succeed(f"grep -q '^CapEff:\\s*0000000000003000$' /proc/{pid}/status")
+
+    with subtest("the kernel's echo replies are off only while the server runs"):
+        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 1")
+        # Hans answers the ping in place of the kernel.
+        client.succeed("ping -c 3 -W 2 server")
+        server.systemctl("stop hans")
+        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 0")
   '';
 }
