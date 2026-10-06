From: "zibao" <zibaone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kodiPackages.sendtokodi: address review feedback
Date: Tue, 06 Oct 2026 18:47:14 +0000
Message-ID: <570970.patch.826b51b51db7@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970/commits/826b51b51db74775449df95c260dcfa66f995833
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006184714.sUn5_Eair2y_0eQjATyPcd8bBcnJv_7VnejW_ZLHqAk@z>

- Build the yq expressions from shell-escaped ids and values and read every default back, so a renamed setting fails the build instead of being silently ignored.
- Keep the system yt-dlp wiring (symlinks and pythonPath) only when ytdlp_source is "system". The yt-dlp-ejs solver package is needed by yt-dlp itself whenever the system package is used, independently of how Deno is provided.
- Lock the add-on's own yt-dlp/Deno download settings in the UI, since nixpkgs provides both.

Assisted-by: Hermes Agent (DeepSeek V4.1 Flash)
---
 .../video/kodi/addons/sendtokodi/default.nix  | 87 +++++++++++--------
 1 file changed, 52 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index f000ccb323a4..3dc02038a227 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -11,33 +11,40 @@
   # Deliberately not named `yt-dlp` to prevent `callPackage` from filling in
   # the top-level default-Python variant.
   ytdlp ? kodi.pythonPackages.yt-dlp,
-  # Default add-on settings patched into resources/settings.xml. Kodi uses
-  # these defaults as long as userdata holds no explicit value. With the
-  # packaged yt-dlp (and its baked-in Deno path), nothing needs to be
-  # downloaded at runtime.
-  settings ? {
-    ytdlp_source = "system";
-    deno_autodownload = false;
-  },
+  # Add-on settings patched into resources/settings.xml. Kodi uses these
+  # defaults as long as userdata holds no explicit value. With the packaged
+  # yt-dlp (and its baked-in Deno path), nothing needs to be downloaded at
+  # runtime.
+  settings ? { },
 }:
 
 let
+  defaultSettings = {
+    ytdlp_source = "system";
+    deno_autodownload = false;
+  };
+
+  effectiveSettings = defaultSettings // settings;
+
+  usesSystemYtdlp = effectiveSettings.ytdlp_source == "system";
+
   settingValueToString =
     value: if builtins.isBool value then lib.boolToString value else toString value;
 
-  # yq expression assigning each requested default (XML-aware: attributes are
-  # addressed as `+@attr`, settings live in `.settings.section.category[].group.setting[]`).
-  yqAssignment = lib.concatMapAttrsStringSep "\n    | " (
-    id: value:
-    "(.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default) = \"${settingValueToString value}\""
-  ) settings;
-
-  # Read the values back and fail the build if one did not land (upstream may
-  # restructure settings.xml).
-  yqGuard = lib.concatMapAttrsStringSep "\n" (
-    id: value:
-    "[ \"$(yq -p=xml -o=json -r '.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default' resources/settings.xml)\" = \"${settingValueToString value}\" ] || { echo 'resources/settings.xml: default for ${id} was not applied' >&2; exit 1; }"
-  ) settings;
+  # Assign one default and read it back, so a renamed or restructured setting
+  # fails the build instead of being silently ignored. `strenv` keeps the id
+  # and the value out of the yq expression itself.
+  patchSetting = id: value: ''
+    id=${lib.escapeShellArg id}
+    value=${lib.escapeShellArg (settingValueToString value)}
+    export id value
+    yq -p=xml -o=xml -i '(.settings.section.category[].group.setting[] | select(.+@id == strenv(id)) | .default) = strenv(value)' resources/settings.xml
+    actual=$(yq -p=xml -o=json -r '.settings.section.category[].group.setting[] | select(.+@id == strenv(id)) | .default' resources/settings.xml)
+    [ "$actual" = "$value" ] || {
+      echo "resources/settings.xml: default for $id was not applied" >&2
+      exit 1
+    }
+  '';
 in
 buildKodiAddon rec {
   pname = "sendtokodi";
@@ -59,29 +66,39 @@ buildKodiAddon rec {
   ];
 
   postPatch = ''
-    # Since 0.10.0 the add-on can use a system-provided yt-dlp ("system"
-    # source) through `importlib.import_module("yt_dlp")`. Expose the
-    # packaged one via the add-on's `lib` directory, which is added to
-    # Kodi's PYTHONPATH (see `passthru.pythonPath`), like script.module.*
-    # add-ons do.
-    mkdir -p lib
-    ln -s ${ytdlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
+    ${lib.optionalString usesSystemYtdlp ''
+      # Since 0.10.0 the add-on can use a system-provided yt-dlp ("system"
+      # source) through `importlib.import_module("yt_dlp")`. Expose the
+      # packaged one via the add-on's `lib` directory, which is added to
+      # Kodi's PYTHONPATH (see `passthru.pythonPath`), like script.module.*
+      # add-ons do.
+      mkdir -p lib
+      ln -s ${ytdlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
 
-    # yt-dlp's JS-challenge solver scripts (used by its "deno" provider) are
-    # shipped in the yt-dlp-ejs python package; expose them as well so that
-    # no solver script is downloaded at runtime.
-    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/
+      # yt-dlp's JS-challenge solver scripts (used by its "deno" provider)
+      # are shipped in the yt-dlp-ejs python package; expose them as well so
+      # no solver script is downloaded at runtime. This is needed whenever
+      # the system yt-dlp is used, regardless of how Deno itself is provided.
+      ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/
+    ''}
 
     # Patch the default values of the given add-on settings.
+    ${lib.concatMapAttrsStringSep "\n" patchSetting effectiveSettings}
+
+    # nixpkgs provides yt-dlp and Deno; lock the add-on's own download
+    # settings so they cannot be changed from Kodi's UI.
     yq -p=xml -o=xml -i '
-    ${yqAssignment}
+      (.settings.section.category[].group.setting[] |
+        select(.+@id == "ytdlp_source" or .+@id == "deno_autodownload") |
+        .enable) = "false"
     ' resources/settings.xml
-    ${yqGuard}
   '';
 
   passthru = {
-    pythonPath = "lib";
     updateScript = nix-update-script { };
+  }
+  // lib.optionalAttrs usesSystemYtdlp {
+    pythonPath = "lib";
   };
 
   meta = {
