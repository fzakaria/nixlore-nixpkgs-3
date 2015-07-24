From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texmacs: point to the right font files at runtime
Date: Fri, 24 Jul 2015 15:10:11 +0000
Message-ID: <8976.patch.6e3e9349d6e9@nixpkgs.nixlore.dev>
In-Reply-To: <8976@nixpkgs.nixlore.dev>
References: <8976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8976/commits/6e3e9349d6e9479fd6faa42d0c6c44dc73cfca79
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two env variables to the wrapper.
Partial fix for #8973.
---
 pkgs/applications/editors/texmacs/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
index a258b6341057..029fa028d2ca 100644
--- a/pkgs/applications/editors/texmacs/default.nix
+++ b/pkgs/applications/editors/texmacs/default.nix
@@ -64,7 +64,11 @@ stdenv.mkDerivation rec {
         (if ghostscriptX == null then "" else "${ghostscriptX}/bin:") +
         (if aspell == null then "" else "${aspell}/bin:") +
         (if tex == null then "" else "${tex}/bin:") +
-        "${xmodmap}/bin:${which}/bin";
+        "${xmodmap}/bin:${which}/bin" +
+        # point to TFM and PK files
+        (if tex == null then "" else " " + 
+          "--set TEX_TFM_PATH ${tex}/share/texmf-dist/fonts/tfm/ " +
+          "--set TEX_PK_PATH ${tex}/share/texmf-dist/fonts/pk/");
 
   meta = {
     description = "WYSIWYW editing platform with special features for scientists";
