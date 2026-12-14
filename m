From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rspamd: disable allow_file_and_shm_inputs for workers
Date: Mon, 14 Dec 2026 18:29:45 +0000
Message-ID: <602421.patch.38c1d820c0cc@nixpkgs.nixlore.dev>
In-Reply-To: <602421@nixpkgs.nixlore.dev>
References: <602421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602421/commits/38c1d820c0cc401127a4fb74b08447fa731c8651
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rspamd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 11867a6601ac..4383bcc8b7e4 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -184,6 +184,10 @@ let
     enabled: socks:
     concatStringsSep "\n  " (flatten (map (each: "bind_socket = \"${each.rawEntry}\";") socks));
 
+  denyFileAndShmInputs = pkgs.writeText "deny-file-and-shm-inputs.inc" ''
+    allow_file_and_shm_inputs = false;
+  '';
+
   rspamdConfFile = pkgs.writeText "rspamd.conf" ''
     .include "$CONFDIR/common.conf"
 
@@ -215,6 +219,11 @@ let
             ${mkBindSockets value.enable value.bindSockets}
             ${optionalString (value.count != null) "count = ${toString value.count};"}
             ${concatStringsSep "\n  " (map (each: ".include \"${each}\"") value.includes)}
+            ${optionalString (elem value.type [
+              "normal"
+              "controller"
+              "rspamd_proxy"
+            ]) ".include(priority=1) \"${denyFileAndShmInputs}\""}
             .include(try=true; priority=1,duplicate=merge) "$LOCAL_CONFDIR/local.d/worker-${includeName}.inc"
             .include(try=${tryOverride}; priority=10) "$LOCAL_CONFDIR/override.d/worker-${includeName}.inc"
           }
