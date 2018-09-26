From: "Jonathan Ferguson" <jono@underscore.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Tidying based on feedback: - short name smerge rather than sublM, - only support 64bit, - add current dev build, - remove unneeded rewrite.
Date: Wed, 26 Sep 2018 00:52:01 +0000
Message-ID: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
In-Reply-To: <47378@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378/commits/8b8cf24537966f9205291b02728457da20ffaa10
X-GitHub-Login: jonoabroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sublime-merge/common.nix   | 13 +++++--------
 pkgs/development/tools/sublime-merge/packages.nix |  6 +++++-
 pkgs/top-level/all-packages.nix                   | 11 +++++++----
 3 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
index 1f5994b6ec7c..6081ef5b9979 100644
--- a/pkgs/development/tools/sublime-merge/common.nix
+++ b/pkgs/development/tools/sublime-merge/common.nix
@@ -34,9 +34,6 @@ in let
           --set-rpath ${libPath}:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"} \
           $i
       done
-
-      # Rewrite pkexec|gksudo argument. Note that we can't delete bytes in binary.
-      sed -i -e 's,/bin/cp\x00,cp\x00\x00\x00\x00\x00\x00,g' sublime_merge
     '';
 
     installPhase = ''
@@ -67,14 +64,14 @@ in stdenv.mkDerivation (rec {
   installPhase = ''
     mkdir -p $out/bin
 
-    cat > $out/bin/sublM <<-EOF
+    cat > $out/bin/smerge <<-EOF
     #!/bin/sh
     exec $sublimeMerge/sublime_merge "\$@"
     EOF
-    chmod +x $out/bin/sublM
+    chmod +x $out/bin/smerge
 
-    ln $out/bin/sublM $out/bin/sublime_merge
-    ln $out/bin/sublM $out/bin/sublimeMerge
+    ln $out/bin/smerge $out/bin/sublime_merge
+    ln $out/bin/smerge $out/bin/sublimeMerge
     mkdir -p $out/share/applications
     ln -s $sublimeMerge/sublime_merge.desktop $out/share/applications/sublime_merge.desktop
     ln -s $sublimeMerge/Icon/256x256/ $out/share/icons
@@ -85,6 +82,6 @@ in stdenv.mkDerivation (rec {
     homepage = https://www.sublimemerge.com/;
     maintainers = with maintainers; [ jonoabroad ];
     license = licenses.unfree;
-    platforms = [ "x86_64-linux" "i686-linux" ];
+    platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/development/tools/sublime-merge/packages.nix b/pkgs/development/tools/sublime-merge/packages.nix
index 6b9e47b64c67..f8b6e4a66840 100644
--- a/pkgs/development/tools/sublime-merge/packages.nix
+++ b/pkgs/development/tools/sublime-merge/packages.nix
@@ -8,4 +8,8 @@ in
       buildVersion = "1058";
       x64sha256 = "1yj3cg3z9421h36mgjprr94p4m0i4hl4ndi215bfp1i1b02rrva8";
     } {};
-  }
\ No newline at end of file
+    sublimeMerge-dev = common {
+      buildVersion = "1060";
+      x64sha256 = "e3b362d9e544157fa6e1811dc4e8892387a0609858a2503f45aeb62f19aefa2a";
+    } {};
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d61dabc91a80..b319f234efef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18786,6 +18786,13 @@ with pkgs;
 
   sublime3-dev = sublime3Packages.sublime3-dev;
 
+  sublimeMergePackages = recurseIntoAttrs (callPackage ../development/tools/sublime-merge/packages.nix { });
+
+  sublimeMerge = sublimeMergePackages.sublimeMerge;
+
+  sublimeMerge-dev = sublimeMergePackages.sublimeMerge-dev;  
+
+
   inherit (callPackages ../applications/version-management/subversion {
       bdbSupport = true;
       httpServer = false;
@@ -18806,10 +18813,6 @@ with pkgs;
     pythonBindings = true;
   });
 
-  sublimeMergePackages = recurseIntoAttrs (callPackage ../development/tools/sublime-merge/packages.nix { });
-
-  sublimeMerge = sublimeMergePackages.sublimeMerge;
-
   subunit = callPackage ../development/libraries/subunit { };
 
   surf = callPackage ../applications/networking/browsers/surf { gtk = gtk2; };
