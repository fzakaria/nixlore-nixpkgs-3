From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/bulwark: add option for PLUGIN_SIGNING_KEY_FILE
Date: Fri, 16 Oct 2026 17:47:19 +0000
Message-ID: <574920.patch.fd0bd52d89e7@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/fd0bd52d89e7100510fd93205f6d81a4ec4560d5
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 29 +++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 49d66502904e..09abcd9cbf08 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -410,6 +410,29 @@ in
       description = "Bulwark configuration. Check [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/.env.example) for all available options, keys are written in camel case.";
     };
 
+    pluginSigningKeyFile = mkOption {
+      type = nullOr path;
+      description = ''
+        Path to a file containing an Ed25519 private key, which is used for signing plugins, so the browser can verify them.
+
+        Generate with
+        ```
+        openssl genpkey -algorithm ed25519 -out plugin-signing.key
+        ```
+      '';
+    };
+    pluginSigningPQKeyFile = mkOption {
+      type = nullOr path;
+      description = ''
+        Path to a file containing an ML-DSA-65 private key, which is used for signing plugins, so the browser can verify them.
+
+        Generate with
+        ```
+        jo alg=mldsa65-ed25519 secretKey=$(openssl rand -base64 64 | tr -d '\n') > plugin-signing-pq.key
+        ```
+      '';
+    };
+
     admin = mkOption {
       type = nullOr (submodule {
         freeformType = format.type;
@@ -840,6 +863,12 @@ in
       }
       // optionalAttrs cfg.updateCheck.enabled {
         BULWARK_UPDATE_CHECK_URL = cfg.updateCheck.url;
+      }
+      // optionalAttrs (cfg.pluginSigningKeyFile != null) {
+        PLUGIN_SIGNING_KEY_FILE = cfg.pluginSigningKeyFile;
+      }
+      // optionalAttrs (cfg.pluginSigningPQKeyFile != null) {
+        PLUGIN_SIGNING_PQ_KEY_FILE = cfg.pluginSigningPQKeyFile;
       };
     };
   };
