From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] t3code: move browser substitutions into a patch
Date: Mon, 16 Nov 2026 19:10:42 +0000
Message-ID: <589125.patch.8c8dde088462@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/8c8dde088462caef9919d6aa7cbb4ff7395c211a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix          | 20 +-------
 .../t3/t3code/use-system-browser.patch        | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/use-system-browser.patch

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index f6d39a27f5a2..9d364c58d63c 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -64,25 +64,7 @@ stdenv.mkDerivation (
       hash = "sha256-S9Rq49GulW3bryT66IfT1wvAtw5zswnT8JvfPwgxazM=";
     };
 
-    postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
-        --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
-                       'const executable = process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);'
-
-      substituteInPlace apps/server/src/preview/PreviewBrowserHost.ts \
-        --replace-fail 'export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";' \
-                       'const nixBrowserAppArmorPath = process.env.T3CODE_BROWSER_APPARMOR_PATH;
-      const nixBrowserProfileName = nixBrowserAppArmorPath ? `t3-nix-''${nixBrowserAppArmorPath.split("/")[3]}` : "t3-chrome-headless-shell";
-      export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/''${nixBrowserProfileName}`;' \
-        --replace-fail 'profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {' \
-                       'profile ''${nixBrowserProfileName} ''${nixBrowserAppArmorPath ?? "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell"} flags=(unconfined) {' \
-        --replace-fail 'include if exists <local/t3-chrome-headless-shell>' \
-                       'include if exists <local/''${nixBrowserProfileName}>'
-
-      substituteInPlace apps/server/src/cli/browser.ts \
-        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
-                       'const browser = env.T3CODE_BROWSER_PATH ? Option.some(env.T3CODE_BROWSER_PATH) : yield* installedBrowser(baseDirPath);'
-    '';
+    patches = lib.optional stdenv.hostPlatform.isLinux ./use-system-browser.patch;
 
     nativeBuildInputs = [
       installShellFiles
diff --git a/pkgs/by-name/t3/t3code/use-system-browser.patch b/pkgs/by-name/t3/t3code/use-system-browser.patch
new file mode 100644
index 000000000000..0fdfcdd6ec64
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/use-system-browser.patch
@@ -0,0 +1,47 @@
+Use the browser selected by the Nix wrapper for previews and setup.
+Keep the upstream defaults when no browser is configured.
+
+--- a/apps/server/src/cli/browser.ts
++++ b/apps/server/src/cli/browser.ts
+@@ -170,4 +170,6 @@
+           : "";
+-      const browser = yield* installedBrowser(baseDirPath);
++      const browser = env.T3CODE_BROWSER_PATH
++        ? Option.some(env.T3CODE_BROWSER_PATH)
++        : yield* installedBrowser(baseDirPath);
+       const missing = Option.isSome(browser)
+         ? yield* PreviewBrowserHost.missingLibraries(browser.value)
+--- a/apps/server/src/preview/PreviewBrowser.ts
++++ b/apps/server/src/preview/PreviewBrowser.ts
+@@ -184,5 +184,6 @@
+
+   const installedExecutable = (release: PreviewBrowserRelease) => {
+-    const executable = path.join(installRoot, release.version, executableName);
++    const executable =
++      process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);
+     return fs.stat(executable).pipe(
+       Effect.map((info) =>
+--- a/apps/server/src/preview/PreviewBrowserHost.ts
++++ b/apps/server/src/preview/PreviewBrowserHost.ts
+@@ -17,5 +17,9 @@
+ /** Set on Ubuntu 23.10+: unprivileged user namespaces need an AppArmor profile. */
+ const USERNS_RESTRICTION = "/proc/sys/kernel/apparmor_restrict_unprivileged_userns";
+-export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";
++// Give each browser in /nix/store its own profile.
++const browserPath = process.env.T3CODE_BROWSER_APPARMOR_PATH;
++const profileName = browserPath ? `t3-nix-${browserPath.split("/")[3]}` : "t3-chrome-headless-shell";
++const profileTarget = browserPath ?? "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell";
++export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/${profileName}`;
+
+ /** Match Ubuntu's Chrome profile; unconfined adds nothing beyond userns. */
+@@ -24,8 +28,8 @@
+ include <tunables/global>
+
+-profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {
++profile ${profileName} ${profileTarget} flags=(unconfined) {
+   userns,
+
+-  include if exists <local/t3-chrome-headless-shell>
++  include if exists <local/${profileName}>
+ }
+ `;
