From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/50] gnuradio: use linked files as much as possible
Date: Sun, 05 Apr 2020 21:49:03 +0000
Message-ID: <84401.patch.39d6b5ceef0c@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/39d6b5ceef0cff36c0937046b2dc68195e5466a7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index db665f156430..a1621f13cfbc 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -1,6 +1,7 @@
 { symlinkJoin
 , unwrapped
 , makeWrapper
+, file
 , python
 , extraPythonPackages ? []
 , extraPaths ? []
@@ -19,7 +20,7 @@ symlinkJoin rec {
       ln -s ${unwrapped}/${python.sitePackages}/* -t $out/${python.sitePackages}
     '';
   };
-  nativeBuildInputs = [ makeWrapper pythonEnv ];
+  nativeBuildInputs = [ makeWrapper pythonEnv file ];
   passthru = {
     inherit unwrapped;
   };
@@ -28,10 +29,12 @@ symlinkJoin rec {
     echo unwrapped python ${unwrapped.pythonEnv}
     echo our python is ${pythonEnv}
     for bin in $out/bin/*; do
-      cp -L "$bin" $bin.tmp
-      sed -i s,${unwrapped.pythonEnv},${pythonEnv},g "$bin".tmp
-      patchShebangs $bin.tmp
-      mv -f $bin.tmp $bin
+      if [[ "$(file -L --mime-type --brief "$bin")" =~ "text/" ]]; then
+        cp -L "$bin" $bin.tmp
+        sed -i s,${unwrapped.pythonEnv},${pythonEnv},g "$bin".tmp
+        patchShebangs $bin.tmp
+        mv -f $bin.tmp $bin
+      fi
     done
   '';
 
