From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] faustCompressors: 0.1.1 -> 1.0
Date: Sat, 23 Jul 2016 19:42:24 +0000
Message-ID: <17215.patch.d22c705b90e1@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215/commits/d22c705b90e1f61839ae2c6dac0d1ce13074d2c2
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/faustCompressors/default.nix         | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/faustCompressors/default.nix b/pkgs/applications/audio/faustCompressors/default.nix
index ea0680568db6..737a531bb3ca 100644
--- a/pkgs/applications/audio/faustCompressors/default.nix
+++ b/pkgs/applications/audio/faustCompressors/default.nix
@@ -1,21 +1,33 @@
 { stdenv, fetchFromGitHub, faust2jaqt, faust2lv2gui }:
 stdenv.mkDerivation rec {
   name = "faustCompressors-${version}";
-  version = "0.1.1";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "magnetophon";
     repo = "faustCompressors";
-    rev = "v${version}";
-    sha256 = "0x5nd2cjhknb4aclhkkjaywx75bi2wj22prgv8n47czi09jcj0jb";
+    rev = "${version}";
+    sha256 = "114dw3qzfr67fclf8y65i1ic6v9jrkvccymi82cddlz45y5i02ys";
   };
 
   buildInputs = [ faust2jaqt faust2lv2gui ];
 
+  patchPhase = ''
+    # just a demo:
+    rm -rf slidingsum.dsp
+  '';
+
   buildPhase = ''
     for f in *.dsp;
     do
       faust2jaqt -double -t 99999 $f
+    done
+    # workaround for a bug in faust2lv2:
+    # https://bitbucket.org/agraef/faust-lv2/issues/7/scale-log-breaks-plugins
+    sed -i "s|\[scale:log\]||" "compressors.lib"
+    cat compressors.lib
+    for f in *.dsp;
+    do
       faust2lv2 -double -gui -t 99999 $f
     done
   '';
