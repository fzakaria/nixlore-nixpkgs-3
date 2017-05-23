From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lkl: split outputs
Date: Tue, 23 May 2017 23:10:21 +0000
Message-ID: <26040.patch.49ecd62c0874@nixpkgs.nixlore.dev>
In-Reply-To: <26040@nixpkgs.nixlore.dev>
References: <26040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26040/commits/49ecd62c087473f0e60aa8c89a0dd1d196427b2e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking out lib allows users to link against lkl without pulling the
kitchen sink into their closure.
---
 pkgs/applications/virtualization/lkl/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
index 2f563ab635e3..e40d054520f7 100644
--- a/pkgs/applications/virtualization/lkl/default.nix
+++ b/pkgs/applications/virtualization/lkl/default.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
   name = "lkl-2017-03-24";
   rev  = "a063e1631db5e2b9b04f184c5e6d185c1cd645cb";
 
+  outputs = [ "dev" "lib" "out" ];
+
   nativeBuildInputs = [ bc python ];
 
   buildInputs = [ fuse libarchive ];
@@ -19,15 +21,15 @@ stdenv.mkDerivation rec {
   prePatch = "patchShebangs arch/lkl/scripts";
 
   installPhase = ''
-    mkdir -p $out/{bin,lib}
+    mkdir -p $out/bin $lib/lib $dev
 
-    # This tool assumes a different directory structure so let's point it at the right location
     cp tools/lkl/bin/lkl-hijack.sh $out/bin
-    substituteInPlace $out/bin/lkl-hijack.sh --replace '/../' '/../lib'
+    sed -i $out/bin/lkl-hijack.sh \
+        -e "s,LD_LIBRARY_PATH=.*,LD_LIBRARY_PATH=$lib/lib,"
 
     cp tools/lkl/{cptofs,cpfromfs,fs2tar,lklfuse} $out/bin
-    cp -r tools/lkl/include $out
-    cp tools/lkl/liblkl*.{a,so} $out/lib
+    cp -r tools/lkl/include $dev/
+    cp tools/lkl/liblkl*.{a,so} $lib/lib
   '';
 
   # We turn off format and fortify because of these errors (fortify implies -O2, which breaks the jitter entropy code):
