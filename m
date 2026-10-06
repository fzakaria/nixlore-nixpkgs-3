From: "zibao" <zibaone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.0
Date: Tue, 06 Oct 2026 18:47:12 +0000
Message-ID: <570970.patch.005ab77ca279@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970/commits/005ab77ca279eb914670de14013f5adec61f3d3f
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006184712.jvhzO8nDag2PepElVJQZwrW0CviWr-gPFCpJmIBdcAo@z>

sendtokodi v0.10.0 re-architected the add-on around yt-dlp and added a
"system" yt-dlp source: the add-on can import a distribution-provided
yt_dlp. Wire the packaged yt-dlp into it:
- expose it (and its solver scripts, yt-dlp-ejs) as lib/yt_dlp /
  lib/yt_dlp_ejs with passthru.pythonPath = "lib";
- default ytdlp_source to "system" and deno_autodownload to false: with
  the packaged yt-dlp nothing is downloaded at runtime;
- drop use-yt-dlp-only.patch; add a nix-update updateScript.

Assisted-by: Hermes Agent (DeepSeek V4.1 Flash)
---
 .../video/kodi/addons/sendtokodi/default.nix  | 71 +++++++++++++++----
 .../addons/sendtokodi/use-yt-dlp-only.patch   | 18 -----
 2 files changed, 58 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/video/kodi/addons/sendtokodi/use-yt-dlp-only.patch

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index 1354e355ae49..cd5fc5ee8cbf 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -5,25 +5,53 @@
   kodi,
   inputstreamhelper,
   requests,
+  nix-update-script,
+  yq-go,
+  # yt-dlp used for the "system" yt-dlp source, built for Kodi's Python.
+  # Deliberately not named `yt-dlp` to prevent `callPackage` from filling in
+  # the top-level default-Python variant.
+  ytdlp ? kodi.pythonPackages.yt-dlp,
+  # Default add-on settings patched into resources/settings.xml. Kodi uses
+  # these defaults as long as userdata holds no explicit value. With the
+  # packaged yt-dlp (and its baked-in Deno path), nothing needs to be
+  # downloaded at runtime.
+  settings ? {
+    ytdlp_source = "system";
+    deno_autodownload = false;
+  },
 }:
 
+let
+  settingValueToString =
+    value: if builtins.isBool value then lib.boolToString value else toString value;
+
+  # yq expression assigning each requested default (XML-aware: attributes are
+  # addressed as `+@attr`, settings live in `.settings.section.category[].group.setting[]`).
+  yqAssignment = lib.concatMapAttrsStringSep "\n    | " (
+    id: value:
+    "(.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default) = \"${settingValueToString value}\""
+  ) settings;
+
+  # Read the values back and fail the build if one did not land (upstream may
+  # restructure settings.xml).
+  yqGuard = lib.concatMapAttrsStringSep "\n" (
+    id: value:
+    "[ \"$(yq -p=xml -o=json -r '.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default' resources/settings.xml)\" = \"${settingValueToString value}\" ] || { echo 'resources/settings.xml: default for ${id} was not applied' >&2; exit 1; }"
+  ) settings;
+in
 buildKodiAddon rec {
   pname = "sendtokodi";
   namespace = "plugin.video.sendtokodi";
-  version = "0.9.924";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "firsttris";
     repo = "plugin.video.sendtokodi";
     tag = "v${version}";
-    hash = "sha256-ycp5/NbRX2rcRRpbpX6LlplyxdfoIwCw39EyQDcyzOU=";
+    hash = "sha256-+xEso7Na+ffo/tdZc33/3UKGk+ZuN5yaPH2Se8CSr8w=";
   };
 
-  patches = [
-    # Use yt-dlp, only. This removes the ability to use youtube_dl, which is
-    # unmaintained and considered vulnerable (see CVE-2024-38519).
-    ./use-yt-dlp-only.patch
-  ];
+  nativeBuildInputs = [ yq-go ];
 
   propagatedBuildInputs = [
     inputstreamhelper
@@ -31,14 +59,31 @@ buildKodiAddon rec {
   ];
 
   postPatch = ''
-    # Remove youtube-dl, which is unmaintained and vulnerable.
-    rm -r lib/youtube_dl lib/youtube_dl_version
-    # Replace yt-dlp with our own packaged version thereof.
-    rm -r lib/yt_dlp
-    echo "${lib.strings.getVersion kodi.pythonPackages.yt-dlp}" >lib/yt_dlp_version
-    ln -s ${kodi.pythonPackages.yt-dlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
+    # Since 0.10.0 the add-on can use a system-provided yt-dlp ("system"
+    # source) through `importlib.import_module("yt_dlp")`. Expose the
+    # packaged one via the add-on's `lib` directory, which is added to
+    # Kodi's PYTHONPATH (see `passthru.pythonPath`), like script.module.*
+    # add-ons do.
+    mkdir -p lib
+    ln -s ${ytdlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
+
+    # yt-dlp's JS-challenge solver scripts (used by its "deno" provider) are
+    # shipped in the yt-dlp-ejs python package; expose them as well so that
+    # no solver script is downloaded at runtime.
+    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/
+
+    # Patch the default values of the given add-on settings.
+    yq -p=xml -o=xml -i '
+    ${yqAssignment}
+    ' resources/settings.xml
+    ${yqGuard}
   '';
 
+  passthru = {
+    pythonPath = "lib";
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://github.com/firsttris/plugin.video.sendtokodi";
     description = "Plays various stream sites on Kodi using yt-dlp";
diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/use-yt-dlp-only.patch b/pkgs/applications/video/kodi/addons/sendtokodi/use-yt-dlp-only.patch
deleted file mode 100644
index fb889b2b2319..000000000000
--- a/pkgs/applications/video/kodi/addons/sendtokodi/use-yt-dlp-only.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/service.py b/service.py
-index 5d588682..99123b4b 100644
---- a/service.py
-+++ b/service.py
-@@ -323,12 +323,7 @@ if not sys.argv[2]:
-     xbmcaddon.Addon().openSettings()
-     exit()
- 
--# Use the chosen resolver while forcing to use youtube_dl on legacy python 2 systems (dlp is python 3.6+)
--if xbmcplugin.getSetting(int(sys.argv[1]),"resolver") == "0" or sys.version_info[0] == 2:
--    from youtube_dl import YoutubeDL
--else:
--   # import lib.yt_dlp as yt_dlp
--    from yt_dlp import YoutubeDL
-+from yt_dlp import YoutubeDL
- 
- # patch broken strptime (see above)
- patch_strptime()
