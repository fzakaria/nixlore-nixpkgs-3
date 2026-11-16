From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] t3code: use the desktop launcher for t3code:// links
Date: Mon, 16 Nov 2026 19:10:40 +0000
Message-ID: <589125.patch.dff3fa5c535b@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/dff3fa5c535be56f4b10a4adebfb47ffd53be382
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix   | 21 ++++++++-------------
 pkgs/by-name/t3/t3code/unwrapped.nix |  2 ++
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 44d13adc42a8..44dbe49bdf76 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -65,10 +65,6 @@ let
     ++ lib.optionals enableJujutsu [ jujutsu ]
     ++ lib.optionals enableOpencode [ opencode ];
 
-  # The resource monitor sidecar is a separate Rust binary that upstream only
-  # builds in its electron-builder pipeline, not in `build:desktop`. The server
-  # checks this variable before any bundled location, and the desktop app's
-  # server child inherits it.
   wrapperArgs =
     lib.optionals (runtimePackages != [ ]) [
       "--prefix"
@@ -76,19 +72,18 @@ let
       ":"
       (lib.makeBinPath runtimePackages)
     ]
-    # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
     ++ [
+      # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
       "--set-default"
       "T3CODE_CLOUDFLARED_PATH"
       (lib.getExe cloudflared)
-    ]
-    # Upstream has no setting to turn telemetry off, so opt out by default.
-    # https://github.com/pingdotgg/t3code/issues/1397
-    ++ [
+      # Opt out by default until upstream provides a setting.
+      # https://github.com/pingdotgg/t3code/issues/1397
       "--set-default"
       "T3CODE_TELEMETRY_ENABLED"
       (lib.boolToString enableTelemetry)
     ]
+    # Both launchers use the separately built resource monitor.
     ++ lib.optionals enableResourceMonitor [
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
@@ -114,10 +109,10 @@ symlinkJoin (finalAttrs: {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
-    for program in "$out/bin"/*; do
-      wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
-    done
+  postBuild = ''
+    wrapProgram "$out/bin/t3" ${lib.escapeShellArgs wrapperArgs}
+    wrapProgram "$out/bin/t3code-desktop" ${lib.escapeShellArgs wrapperArgs} \
+      --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
   '';
 
   passthru = {
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index cdbaf29d0d98..91fef18e540a 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -219,6 +219,7 @@ stdenv.mkDerivation (
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
+        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -286,6 +287,7 @@ stdenv.mkDerivation (
         icon = "t3code";
         startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
       })
     ];
 
