From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openmw-tes3mp: install only needed files
Date: Tue, 25 Jul 2017 18:39:29 +0000
Message-ID: <27646.patch.6a9b37cd0503@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646/commits/6a9b37cd0503881a046073feef722e81a2e76316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/tes3mp.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
index 275f6cc396e0..cb9e296cdd4f 100644
--- a/pkgs/games/openmw/tes3mp.nix
+++ b/pkgs/games/openmw/tes3mp.nix
@@ -77,21 +77,30 @@ in stdenv.mkDerivation rec {
 
   installPhase = ''
     prefix=$out/opt/tes3mp
-    mkdir -p $prefix $out/etc/openmw $out/bin
+    mkdir -p $prefix/build $out/etc/openmw $out/bin
+    for i in build/*; do
+      if [ -f "$i" ] && [ -x "$i" ]; then
+        mv "$i" $prefix/build
+      fi
+    done
+    mv build/resources $prefix/build
+    mv build/{settings-default.cfg,openmw.cfg,gamecontrollerdb.txt} $out/etc/openmw
+    mv keepers $prefix
 
-    mv build keepers $prefix
     for i in tes3mp.sh tes3mp-browser.sh tes3mp-server.sh
     do
-      substitute $i $out/bin/$i \
+      bin="$out/bin/''${i%.sh}"
+      mv $i $bin
+      substituteInPlace $bin \
         --replace build/ $prefix/build/
-      chmod +x $out/bin/$i
+      chmod +x $bin
     done
     ln -s $prefix/keepers/*.cfg $out/etc/openmw/
 
-    wrapProgram $out/bin/tes3mp-server.sh \
+    wrapProgram $out/bin/tes3mp-server \
       --run "mkdir -p ~/.config/openmw" \
       --run "cd ~/.config/openmw" \
-      --run "[ -d PluginKeepers ] || cp --no-preserve=mode -r $prefix/keepers/PluginExamples ." \
+      --run "[ -d PluginExamples ] || cp --no-preserve=mode -r $prefix/keepers/PluginExamples ." \
       --run "[ -f tes3mp-server.cfg ] || echo \"[Plugins] home = \$HOME/.config/openmw/PluginExamples\" > tes3mp-server.cfg"
   '';
 
