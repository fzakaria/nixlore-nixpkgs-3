From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] t3code-cli: use chrome-headless-shell for browser previews
Date: Tue, 22 Dec 2026 07:12:36 +0000
Message-ID: <605884.patch.c8644019ced5@nixpkgs.nixlore.dev>
In-Reply-To: <605884@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884/commits/c8644019ced5d8a212ac9ddebce12a3ccb86db5a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce the CLI closure by almost 1 GiB.

Assisted-by: Codex (GPT-6.3-Astra)
Assisted-by: Cursor (Claude Opus 5.6)
---
 pkgs/by-name/t3/t3code-cli/browser-test.nix |  2 +-
 pkgs/by-name/t3/t3code-cli/browser.nix      | 29 +++++++++++++++++++++
 pkgs/by-name/t3/t3code-cli/package.nix      | 17 ++++--------
 3 files changed, 35 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code-cli/browser.nix

diff --git a/pkgs/by-name/t3/t3code-cli/browser-test.nix b/pkgs/by-name/t3/t3code-cli/browser-test.nix
index f53369513f97..b8ec93b243d6 100644
--- a/pkgs/by-name/t3/t3code-cli/browser-test.nix
+++ b/pkgs/by-name/t3/t3code-cli/browser-test.nix
@@ -42,7 +42,7 @@ testers.runNixOSTest {
     with subtest("the browser renders with its sandbox enabled"):
         output = machine.succeed(
             "runuser -u browser -- timeout 30s ${lib.getExe browser} "
-            "--headless=new --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
+            "--headless --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
             "'data:text/html,<h1>t3code-browser-ok</h1>'"
         )
         assert "t3code-browser-ok" in output
diff --git a/pkgs/by-name/t3/t3code-cli/browser.nix b/pkgs/by-name/t3/t3code-cli/browser.nix
new file mode 100644
index 000000000000..c90356d4dd3a
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-cli/browser.nix
@@ -0,0 +1,29 @@
+{
+  playwright-driver,
+  runCommand,
+  stdenv,
+}:
+let
+  platform =
+    {
+      x86_64-linux = "linux64";
+      aarch64-linux = "linux-arm64";
+    }
+    .${stdenv.hostPlatform.system} or null;
+  name = "chrome-headless-shell";
+  executable = "${playwright-driver.components.chromium-headless-shell}/${name}-${platform}/${name}";
+in
+if platform == null then
+  null
+else
+  runCommand name
+    {
+      # AppArmor matches the real executable.
+      passthru.appArmorPath = executable;
+      meta.mainProgram = name;
+    }
+    ''
+      test -x ${executable}
+      mkdir -p "$out/bin"
+      ln -s ${executable} "$out/bin/${name}"
+    ''
diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
index 28f21ad50b2f..b02ba1bcf5fa 100644
--- a/pkgs/by-name/t3/t3code-cli/package.nix
+++ b/pkgs/by-name/t3/t3code-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   callPackage,
-  chromium,
   cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
@@ -10,16 +9,7 @@
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
-  browser ?
-    if
-      lib.elem stdenv.hostPlatform.system [
-        "x86_64-linux"
-        "aarch64-linux"
-      ]
-    then
-      chromium
-    else
-      null,
+  browser ? callPackage ./browser.nix { inherit stdenv; },
   enableBitbucket ? false,
   bitbucket-cli,
   enableClaude ? false,
@@ -49,7 +39,10 @@
 let
   withBrowser = browser != null;
   browserAppArmorPath =
-    if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
+    if browser ? browser then
+      "${browser.browser}/libexec/chromium/chromium"
+    else
+      browser.appArmorPath or (lib.getExe browser);
 
   runtimePackages =
     lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
