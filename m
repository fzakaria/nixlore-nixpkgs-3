From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stevia: add presage word completion support
Date: Mon, 14 Dec 2026 21:29:04 +0000
Message-ID: <602501.patch.4eb3172d52df@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/4eb3172d52df5d59e9250860da4ebdd83ba1e561
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove duplicate hunspell in buildInputs.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stevia/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index 5c599cfe5a7a..fc787b83ed55 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -23,10 +23,19 @@
   json-glib,
   libhandy,
   libxkbcommon,
+  presage,
   systemdLibs,
   directoryListingUpdater,
   dconf,
+  phosh-osk-data,
+
+  # Allow user to override included languages
+  # Defaults to installing all available languages
+  languages ? phosh-osk-data.languages,
 }:
+let
+  presageData = phosh-osk-data.override { inherit languages; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stevia";
   version = "0.59.0";
@@ -66,17 +75,23 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-devtools
     gnome-desktop
     gtk3
-    hunspell
     libsoup_3
     hunspell
     uim
     json-glib
     libhandy
     libxkbcommon
+    (presage.override { withHunspell = false; })
     systemdLibs
     dconf
   ];
 
+  postInstall = ''
+    mkdir -p "$out"/share/phosh/osk
+    ln -s ${presageData}/share/phosh/osk/presage \
+      "$out"/share/phosh/osk
+  '';
+
   passthru = {
     updateScript = directoryListingUpdater {
       pname = "phosh-osk-stevia";
