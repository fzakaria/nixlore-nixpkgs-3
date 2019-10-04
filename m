From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draftsight: 2018SP2 -> 2019SP0
Date: Fri, 04 Oct 2019 15:06:20 +0000
Message-ID: <65065.c538436733@nixpkgs.nixlore.dev>
In-Reply-To: <65065@nixpkgs.nixlore.dev>
References: <65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65065#issuecomment-538436733
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I am trying to follow your directions here, but I am still stuck at:

```
[nix-shell:~]$ DraftSight 
terminate called after throwing an instance of 'std::runtime_error'
  what():  This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.

Reinstalling the application may fix this problem.
Aborted
```
Below is the patch for what I'm trying from `draftsight-update/auto-update/draftsight`:

```diff
diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
index 0314168431a..3e500b28000 100644
--- a/pkgs/applications/graphics/draftsight/default.nix
+++ b/pkgs/applications/graphics/draftsight/default.nix
@@ -27,9 +27,7 @@ stdenv.mkDerivation {
       patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
                --set-rpath $libPath:\$ORIGIN/../Libraries \
                $out/draftsight/opt/dassault-systemes/DraftSight/Linux/$exe
-      makeWrapper $out/draftsight/opt/dassault-systemes/DraftSight/Linux/$exe \
-          $out/bin/$exe \
-          --prefix "QT_XKB_CONFIG_ROOT" ":" "${xkeyboard_config}/share/X11/xkb"
+      ln -s $out/draftsight/opt/dassault-systemes/DraftSight/Linux/$exe $out/bin/$exe
     done
     for lib in $out/draftsight/opt/dassault-systemes/DraftSight/Libraries/*.so*; do
       # DraftSight ships with broken symlinks for some reason
@@ -55,6 +53,8 @@ stdenv.mkDerivation {
     find $out/draftsight/opt/dassault-systemes/DraftSight/APISDK/Samples/C++ \
          -type d -name _lib | xargs rm -r
   '';
+  qtWrapperArgs = [ "--prefix" "QT_XKB_CONFIG_ROOT" ":" "${xkeyboard_config}/share/X11/xkb" ];
+  qtPluginPrefix = "$out/draftsight/opt/dassault-systemes/DraftSight/PlugIns/QtPlugIns";
 
   # TODO: Figure out why HelpGuide segfaults at startup.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f642f9e1832..5b8ce6df559 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17459,7 +17459,7 @@ in
 
   dr14_tmeter = callPackage ../applications/audio/dr14_tmeter { };
 
-  draftsight = callPackage ../applications/graphics/draftsight { };
+  draftsight = qt5.callPackage ../applications/graphics/draftsight { };
 
   dragonfly-reverb = callPackage ../applications/audio/dragonfly-reverb { };
 
```
