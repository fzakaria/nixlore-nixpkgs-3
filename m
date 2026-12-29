From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-server: use node24, use finalAttrs pattern, add n8henrie to maintainers
Date: Tue, 29 Dec 2026 19:56:53 +0000
Message-ID: <609082.patch.07edcc59b395@nixpkgs.nixlore.dev>
In-Reply-To: <609082@nixpkgs.nixlore.dev>
References: <609082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609082/commits/07edcc59b395c982253da8422b99ab9f4a659847
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLM policy: ChatGPT identified the node26 vs node24 issue, otherwise written by hand
---
 pkgs/by-name/zw/zwave-js-server/package.nix | 55 ++++++++++++---------
 1 file changed, 31 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-server/package.nix b/pkgs/by-name/zw/zwave-js-server/package.nix
index af228b5eeaed..1d11f93fa994 100644
--- a/pkgs/by-name/zw/zwave-js-server/package.nix
+++ b/pkgs/by-name/zw/zwave-js-server/package.nix
@@ -3,35 +3,42 @@
   buildNpmPackage,
   fetchFromGitHub,
   nixosTests,
+  nodejs_24,
 }:
 
-buildNpmPackage rec {
-  pname = "zwave-js-server";
-  version = "3.13.0";
+(buildNpmPackage.override {
+  nodejs = nodejs_24;
+})
+  (finalAttrs: {
+    pname = "zwave-js-server";
+    version = "3.13.0";
 
-  src = fetchFromGitHub {
-    owner = "zwave-js";
-    repo = "zwave-js-server";
-    rev = version;
-    hash = "sha256-XPJ/t2vUObdbiEmSzY9C0SV9drYA1qU3BAX9bndJmQA=";
-  };
+    src = fetchFromGitHub {
+      owner = "zwave-js";
+      repo = "zwave-js-server";
+      rev = finalAttrs.version;
+      hash = "sha256-XPJ/t2vUObdbiEmSzY9C0SV9drYA1qU3BAX9bndJmQA=";
+    };
 
-  npmDepsHash = "sha256-WgN/f+wCBUHZ/Iay7flqVLMSqqIfAgLiV7sUtTYvoNg=";
+    npmDepsHash = "sha256-WgN/f+wCBUHZ/Iay7flqVLMSqqIfAgLiV7sUtTYvoNg=";
 
-  # For some reason the zwave-js dependency is in devDependencies
-  npmFlags = [ "--include=dev" ];
+    # For some reason the zwave-js dependency is in devDependencies
+    npmFlags = [ "--include=dev" ];
 
-  passthru = {
-    tests = {
-      inherit (nixosTests) zwave-js;
+    passthru = {
+      tests = {
+        inherit (nixosTests) zwave-js;
+      };
     };
-  };
 
-  meta = {
-    changelog = "https://github.com/zwave-js/zwave-js-server/releases/tag/${version}";
-    description = "Small server wrapper around Z-Wave JS to access it via a WebSocket";
-    license = lib.licenses.asl20;
-    homepage = "https://github.com/zwave-js/zwave-js-server";
-    maintainers = with lib.maintainers; [ graham33 ];
-  };
-}
+    meta = {
+      changelog = "https://github.com/zwave-js/zwave-js-server/releases/tag/${finalAttrs.version}";
+      description = "Small server wrapper around Z-Wave JS to access it via a WebSocket";
+      license = lib.licenses.asl20;
+      homepage = "https://github.com/zwave-js/zwave-js-server";
+      maintainers = with lib.maintainers; [
+        graham33
+        n8henrie
+      ];
+    };
+  })
