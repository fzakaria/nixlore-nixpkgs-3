From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Chromium: Add desktop entry.
Date: Sun, 16 Mar 2014 12:39:08 +0000
Message-ID: <1970.patch.5533e05ca151@nixpkgs.nixlore.dev>
In-Reply-To: <1970@nixpkgs.nixlore.dev>
References: <1970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1970/commits/5533e05ca151a1763b57b86e212968b7f6bddf17
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/default.nix     | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index baf67371769d..6b57acc2d356 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, ninja, which
+{ stdenv, fetchurl, makeWrapper, ninja, which, makeDesktopItem
 
 # default dependencies
 , bzip2, flac, speex
@@ -155,6 +155,17 @@ let
   libExecPath = "$out/libexec/${packageName}";
   sandboxPath = "${sandbox}/bin/${packageName}_sandbox";
 
+  desktopItem = makeDesktopItem {
+    name = "Chromium";
+    exec = "chromium";
+    icon = "chromium";
+    comment = "An open source web browser from Google";
+    desktopName = "Chromium";
+    genericName = "Web browser";
+    mimeType = "text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp;x-scheme-handler/mailto;x-scheme-handler/webcal";
+    categories = "Network;WebBrowser";
+  };
+
 in stdenv.mkDerivation rec {
   name = "${packageName}-${src.version}";
   inherit packageName src;
@@ -266,6 +277,9 @@ in stdenv.mkDerivation rec {
       mkdir -vp "$logo_output_path"
       cp -v "$icon_file" "$logo_output_path/${packageName}.png"
     done
+
+    mkdir -vp "$out/share/applications"
+    cp -v "${desktopItem}/share/applications/"* "$out/share/applications"
   '';
 
   passthru = {
