From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: make the nixpkgs symlink permanent
Date: Sun, 25 Nov 2018 13:36:03 +0000
Message-ID: <51026.patch.fb9cfa11ad6b@nixpkgs.nixlore.dev>
In-Reply-To: <51026@nixpkgs.nixlore.dev>
References: <51026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51026/commits/fb9cfa11ad6b9aeff920ba7c271c6c108e6d1a49
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to set `NIX_PATH=/path/to/nixpkgs` and still have a working
`<nixpkgs>`.

The `./nixpkgs -> .` symlink was initially introduced as a way to allow
backward-compatibility. Instead of generating it on channel creation,
add it to the repository directly. That way even a git checkout will
work the same way.
---
 nixos/lib/make-channel.nix                 | 1 -
 nixos/lib/make-disk-image.nix              | 3 ---
 nixos/modules/installer/cd-dvd/channel.nix | 3 ---
 nixpkgs                                    | 1 +
 4 files changed, 1 insertion(+), 7 deletions(-)
 create mode 120000 nixpkgs

diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index 9b920b989fcf..1647fa862da9 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -22,7 +22,6 @@ pkgs.releaseTools.makeSourceTarball {
     mkdir -p $out/tarballs
     cp -prd . ../$releaseName
     chmod -R u+w ../$releaseName
-    ln -s . ../$releaseName/nixpkgs # hack to make ‘<nixpkgs>’ work
     NIX_STATE_DIR=$TMPDIR nix-env -f ../$releaseName/default.nix -qaP --meta --xml \* > /dev/null
     cd ..
     chmod -R u+w $releaseName
diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index bf32a36895c5..8e35f9f08d54 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -86,9 +86,6 @@ let format' = format; in let
     mkdir -p $out
     cp -prd ${nixpkgs} $out/nixos
     chmod -R u+w $out/nixos
-    if [ ! -e $out/nixos/nixpkgs ]; then
-      ln -s . $out/nixos/nixpkgs
-    fi
     rm -rf $out/nixos/.git
     echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
   '';
diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index 01cfe8a02e10..91863fb0a814 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -18,9 +18,6 @@ let
       mkdir -p $out
       cp -prd ${nixpkgs} $out/nixos
       chmod -R u+w $out/nixos
-      if [ ! -e $out/nixos/nixpkgs ]; then
-        ln -s . $out/nixos/nixpkgs
-      fi
       echo -n ${config.system.nixos.revision} > $out/nixos/.git-revision
       echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
       echo ${config.system.nixos.versionSuffix} | sed -e s/pre// > $out/nixos/svn-revision
diff --git a/nixpkgs b/nixpkgs
new file mode 120000
index 000000000000..8f3fd38f72ea
--- /dev/null
+++ b/nixpkgs
@@ -0,0 +1 @@
+nixpkgs
\ No newline at end of file
