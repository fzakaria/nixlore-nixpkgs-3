From: "Ryan Lue" <hello@ryanlue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: listen on the configured internal port
Date: Wed, 16 Dec 2026 18:48:59 +0000
Message-ID: <603341.patch.d795acfff33f@nixpkgs.nixlore.dev>
In-Reply-To: <603341@nixpkgs.nixlore.dev>
References: <603341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603341/commits/d795acfff33fc3254a6cd99d3298907551a749a8
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/video/frigate.nix | 14 ++++++++++++--
 nixos/tests/frigate.nix                  |  4 +++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index d96424ed280f..83eda6b53f32 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -12,7 +12,9 @@ let
     converge
     elem
     filterAttrsRecursive
+    hasInfix
     hasPrefix
+    isString
     literalExpression
     makeLibraryPath
     mkDefault
@@ -29,6 +31,14 @@ let
 
   format = pkgs.formats.yaml { };
 
+  # Frigate calls itself on this port and trusts requests arriving on it as admin.
+  # A bare port binds to loopback only; an "address:port" value is used as-is.
+  internalListen =
+    let
+      listen = cfg.settings.networking.listen.internal or 5000;
+    in
+    if isString listen && hasInfix ":" listen then listen else "127.0.0.1:${toString listen}";
+
   filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) cfg.settings;
 
   configFileUnchecked = format.generate "frigate.yaml" filteredConfig;
@@ -674,9 +684,9 @@ in
           };
         };
         extraConfig = ''
-          # Frigate wants to connect on 127.0.0.1:5000 for unauthenticated requests
+          # Frigate connects to its internal port for unauthenticated requests
           # https://github.com/NixOS/nixpkgs/issues/370349
-          listen 127.0.0.1:5000;
+          listen ${internalListen};
 
           # vod settings
           vod_base_url "";
diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
index ca6fc5a5c621..5619d72a13c9 100644
--- a/nixos/tests/frigate.nix
+++ b/nixos/tests/frigate.nix
@@ -18,6 +18,8 @@
         settings = {
           mqtt.enabled = false;
 
+          networking.listen.internal = 5010;
+
           cameras.test = {
             ffmpeg = {
               input_args = "-fflags nobuffer -strict experimental -fflags +genpts+discardcorrupt -r 10 -use_wallclock_as_timestamps 1";
@@ -73,7 +75,7 @@
     machine.log(machine.succeed("http --ignore-stdin --check-status --session=frigate get http://localhost/api/version"))
 
     # make unauthenticated api request
-    machine.log(machine.succeed("http --ignore-stdin --check-status get http://localhost:5000/api/version"))
+    machine.log(machine.succeed("http --ignore-stdin --check-status get http://localhost:5010/api/version"))
 
     # wait for a recording to appear
     machine.wait_for_file("/var/cache/frigate/test@*.mp4")
