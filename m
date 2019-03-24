From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] firefoxPackages: add option to install autoconfig file
Date: Sun, 24 Mar 2019 08:08:16 +0000
Message-ID: <58195.patch.8efe9309a529@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195/commits/8efe9309a5292de0fc1d18f4f8d48657677daf93
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option installAutoConfig, which installs an autoconfig.js
file in the appropriate subdirectory of the firefox runtime.
---
 .../networking/browsers/firefox/common.nix            | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 15de1a763d90..4afe701762c0 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -1,5 +1,5 @@
 { pname, ffversion, meta, updateScript ? null
-, src, unpackPhase ? null, patches ? []
+, src, unpackPhase ? null, patches ? [], installAutoConfig ? false
 , extraNativeBuildInputs ? [], extraConfigureFlags ? [], extraMakeFlags ? []
 , isIceCatLike ? false, icversion ? null
 , isTorBrowserLike ? false, tbversion ? null }:
@@ -311,6 +311,15 @@ stdenv.mkDerivation rec {
 
     # Needed to find Mozilla runtime
     gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
+  ''
+    # As for why this is needed, see: https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig
+    + lib.optionalString (stdenv.isLinux && installAutoConfig) ''
+    # Prepare for autoconfig
+    mkdir -p "$out/lib/firefox/defaults/pref"
+    cat > "$out/lib/firefox/defaults/pref/autoconfig.js" <<EOF
+      pref("general.config.filename", "mozilla.cfg");
+      pref("general.config.obscure_value", 0);
+    EOF
   '';
 
   postFixup = lib.optionalString stdenv.isLinux ''
