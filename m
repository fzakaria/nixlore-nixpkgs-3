From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl: refactor
Date: Thu, 28 May 2015 13:35:15 +0000
Message-ID: <8039.patch.71df2041cde3@nixpkgs.nixlore.dev>
In-Reply-To: <8039@nixpkgs.nixlore.dev>
References: <8039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8039/commits/71df2041cde3e6b3bcd38e988529259fcd4ff960
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 31 +++++++++++++++-----------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index 14d6dccb041f..e0ea81a5fa20 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchurl, makeWrapper, python, zip, pandoc, ffmpeg }:
+{ stdenv, fetchurl, ffmpeg, makeWrapper, pandoc, python, zip }:
 
-with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "youtube-dl-${version}";
   version = "2015.05.20";
@@ -10,33 +9,39 @@ stdenv.mkDerivation rec {
     sha256 = "1crfada7vq3d24062wr06sfam66cf14j06wnhg7w5ljzrbynvpll";
   };
 
-  buildInputs = [ python makeWrapper zip pandoc ];
+  nativeBuildInputs = [ pandoc ];
+
+  buildInputs = [ python makeWrapper zip ];
 
   patchPhase = ''
     rm youtube-dl
   '';
 
-  configurePhase = ''
-    makeFlagsArray=( PREFIX=$out SYSCONFDIR=$out/etc PYTHON=${python}/bin/python )
-  '';
+  makeFlags = [
+    "PREFIX=$(out)"
+    "SYSCONFDIR=$(out)/etc"
+    "PYTHON=${python.interpreter}"
+  ];
 
   postInstall = ''
-    # ffmpeg is used for post-processing and fixups
+    # Include FFmpeg for post-processing & transcoding support
+    # Ensure ffmpeg is available in $PATH for youtube-dl
     wrapProgram $out/bin/youtube-dl --prefix PATH : "${ffmpeg}/bin"
   '';
 
-  meta = {
-    homepage = "http://rg3.github.com/youtube-dl/";
-    repositories.git = https://github.com/rg3/youtube-dl.git;
+  meta = with stdenv.lib; {
     description = "Command-line tool to download videos from YouTube.com and other sites";
+    homepage = http://rg3.github.com/youtube-dl/;
+    repositories.git = https://github.com/rg3/youtube-dl.git;
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ AndersonTorres bluescreen303 fuuzetsu phreedom simons ];
+    platforms = with platforms; linux ++ darwin;
+
     longDescription = ''
       youtube-dl is a small, Python-based command-line program
       to download videos from YouTube.com and a few more sites.
       youtube-dl is released to the public domain, which means
       you can modify it, redistribute it or use it however you like.
     '';
-    license = licenses.publicDomain;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ bluescreen303 simons phreedom AndersonTorres fuuzetsu ];
   };
 }
