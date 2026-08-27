From: "Daniil Makarov" <67906675+Daniil-Makarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regreet: fix static backgrounds falling back to GStreamer
Date: Thu, 27 Aug 2026 14:04:25 +0000
Message-ID: <557063.patch.c5b982c9a665@nixpkgs.nixlore.dev>
In-Reply-To: <557063@nixpkgs.nixlore.dev>
References: <557063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557063/commits/c5b982c9a665682e707dc339538712eebffcedd8
X-GitHub-Login: Daniil-Makarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.5.0 static images are decoded through glycin, which needs its
loaders and the MIME database in XDG_DATA_DIRS, and bwrap in PATH for
the sandbox. With any of them missing the decode fails and ReGreet falls
back to gtk::MediaFile, playing the still image as a looping video
through GStreamer; in a greeter session that ends with the greeter being
killed by a Wayland protocol error and restarted by greetd.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/re/regreet/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 15ece70589e0..9dc231e7f811 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -5,13 +5,17 @@
   pkg-config,
   wrapGAppsHook4,
   accountsservice,
+  bubblewrap,
   dbus,
   glib,
+  glycin-loaders,
   gst_all_1,
   gtk4,
+  libglycin,
   pango,
   librsvg,
   libseccomp,
+  shared-mime-info,
   nix-update-script,
 }:
 
@@ -37,6 +41,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     glib
     gtk4
+    # Static backgrounds are decoded by glycin since 0.5.0, not GStreamer
+    libglycin.setupHook
+    glycin-loaders
     gst_all_1.gstreamer # Used for animated wallpapers or video playback
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-base
@@ -45,6 +52,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libseccomp
   ];
 
+  # glycin also needs the MIME database to detect the image type, and bwrap in
+  # PATH for its sandbox; a greeter session provides neither
+  # See https://github.com/NixOS/nixpkgs/issues/557002
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+      --prefix PATH : "${lib.makeBinPath [ bubblewrap ]}"
+    )
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
