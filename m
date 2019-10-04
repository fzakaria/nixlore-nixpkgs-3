From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Run `sed` commands consistently
Date: Fri, 04 Oct 2019 12:25:33 +0000
Message-ID: <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
In-Reply-To: <70392@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392/commits/c7da4dc81b130e7e72bb190cee814a9d007db798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/audio/beets/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 25fd32c534ee..8fd34368aa1b 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -203,7 +203,7 @@ in pythonPackages.buildPythonApplication rec {
       test/test_replaygain.py
   '' + optionalString enableAcousticbrainzSubmit ''
     # Replace the extractor's executable name searched in $PATH with the absolute path of the executable from the store
-    sed -i -e s,streaming_extractor_music,${essentia}/bin/essentia_streaming_extractor_music,g beetsplug/absubmit.py
+    sed -i -e 's,streaming_extractor_music,${essentia}/bin/essentia_streaming_extractor_music,g' beetsplug/absubmit.py
   '';
 
   postInstall = ''
