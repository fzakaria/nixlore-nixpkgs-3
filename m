From: "zibao" <zibaone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kodiPackages.sendtokodi: address Deno review feedback
Date: Tue, 06 Oct 2026 18:47:16 +0000
Message-ID: <570970.patch.91af733956c6@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970/commits/91af733956c6e43688f197c55cb1afde19b82303
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- core/deno_manager.py: fall back to the packaged Deno when `deno` is not
  on PATH, so the add-on-managed yt-dlp sources ("stable"/"nightly") can
  still run JS challenges. Kodi's wrapper does not extend PATH, and the
  upstream yt-dlp tarballs do not carry nixpkgs' baked-in runtime path.
- resources/settings.xml: disable the "Select Deno version" and "Update
  Deno now" action buttons as well; they download upstream Deno builds
  that do not run on NixOS.

Assisted-by: Hermes Agent (DeepSeek V4.1 Flash)
---
 .../video/kodi/addons/sendtokodi/default.nix  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index 22068bc2f2d2..8d2d92bbd077 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -7,6 +7,10 @@
   requests,
   nix-update-script,
   yq-go,
+  # Deno used by the default nixpkgs yt-dlp (which bakes its path into
+  # yt_dlp/utils/_jsruntime.py). The add-on manages its own yt-dlp for the
+  # "stable"/"nightly" sources, so it does not see that baked-in path.
+  deno,
   # yt-dlp used for the "system" yt-dlp source, built for Kodi's Python.
   # Deliberately not named `yt-dlp` to prevent `callPackage` from filling in
   # the top-level default-Python variant.
@@ -66,6 +70,14 @@ buildKodiAddon rec {
   ];
 
   postPatch = ''
+    # Kodi's wrapper does not put deno on PATH. Make the add-on fall back to
+    # the packaged Deno so that its own yt-dlp ("stable"/"nightly" sources)
+    # finds a JavaScript runtime as well; nixpkgs' yt-dlp already has this
+    # path baked in, but a downloaded yt-dlp does not.
+    substituteInPlace core/deno_manager.py \
+      --replace-fail 'return shutil.which("deno")' \
+        'return shutil.which("deno") or "${lib.getExe deno}"'
+
     ${lib.optionalString usesSystemYtdlp ''
       # Since 0.10.0 the add-on can use a system-provided yt-dlp ("system"
       # source) through `importlib.import_module("yt_dlp")`. Expose the
@@ -86,10 +98,14 @@ buildKodiAddon rec {
     ${lib.concatMapAttrsStringSep "\n" patchSetting effectiveSettings}
 
     # nixpkgs provides yt-dlp and Deno; lock the add-on's own download
-    # settings so they cannot be changed from Kodi's UI.
+    # settings and Deno version buttons so they cannot be triggered from
+    # Kodi's UI. (The upstream Deno binaries do not run on NixOS.)
     yq -p=xml -o=xml -i '
       (.settings.section.category[].group.setting[] |
-        select(.+@id == "ytdlp_source" or .+@id == "deno_autodownload") |
+        select(.+@id == "ytdlp_source"
+          or .+@id == "deno_autodownload"
+          or .+@id == "deno_select_version_action"
+          or .+@id == "deno_update_now_action") |
         .enable) = "false"
     ' resources/settings.xml
   '';
