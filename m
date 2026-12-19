From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: clean up and modernise
Date: Sat, 19 Dec 2026 22:15:38 +0000
Message-ID: <603079.r6426742541@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079#pullrequestreview-6426742541
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall LGTM. `tests.wrapped` can fail evaluation due to an unfree plugin (distroav, because of ndi), but that is only noticeable when unfree isn't allowed.

`test-plugin.nix` also doesn't seem to detect crashes: `obs-livesplit-one` aborts OBS because of missing certs, and its test still passes.

Here is a diff that makes the test fail when OBS exits early, and adds `cacert` so `obs-livesplit-one` no longer crashes. With it, all plugin tests pass on x86_64-linux and aarch64-linux. Might be worth giving it a try:

```diff
--- a/pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/test-plugin.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   runCommand,
   xvfb-run,
   mesa,
@@ -15,16 +16,25 @@ let
 in
 runCommand "${plugin.name}-obs-studio-test"
   {
-    nativeBuildInputs = [ xvfb-run ];
+    nativeBuildInputs = [
+      cacert
+      xvfb-run
+    ];
     meta.platforms = lib.platforms.linux;
   }
   ''
     export HOME=$(mktemp -d) XDG_CONFIG_HOME=$(mktemp -d)
     export __EGL_VENDOR_LIBRARY_FILENAMES=${mesa}/share/glvnd/egl_vendor.d/50_mesa.json
 
-    xvfb-run timeout -k 10 -s INT 20 ${lib.getExe obs} --verbose --minimize-to-tray >obs.log 2>&1 || true
+    xvfb-run timeout -k 10 -s INT 20 ${lib.getExe obs} --verbose --minimize-to-tray >obs.log 2>&1 || status=$?
     cat obs.log
 
+    # timeout exits with 124 if OBS was still running
+    if [ "''${status:-0}" -ne 124 ]; then
+      echo "OBS exited before the timeout, with status ''${status:-0}"
+      exit 1
+    fi
+
     grep 'module failed to open' obs.log && exit 1
     grep -E "Loading module: ($(cd ${plugin}/lib && ls obs-plugins/*.so obs-modules/plugins/*.so 2>/dev/null | xargs -n1 basename | paste -sd'|'))\$" obs.log

```
