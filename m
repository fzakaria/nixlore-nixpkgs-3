From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] build-support: Avoid rpmbuild -ta.
Date: Thu, 18 Apr 2013 17:05:10 +0000
Message-ID: <470.patch.2c564021e9ce@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/2c564021e9ce41b6d0e5344f1537091cedfebf6a
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 365d862b74d3..7719dd73ce8f 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -595,21 +595,26 @@ rec {
     buildPhase = ''
       eval "$preBuild"
 
-      # Hacky: RPM looks for <basename>.spec inside the tarball, so
-      # strip off the hash.
-      stripHash "$src"
-      srcName="$strippedName"
-      cp "$src" "$srcName" # `ln' doesn't work always work: RPM requires that the file is owned by root
-
       export HOME=/tmp/home
       mkdir $HOME
 
       rpmout=/tmp/rpmout
-      mkdir $rpmout $rpmout/SPECS $rpmout/BUILD $rpmout/RPMS $rpmout/SRPMS
+      mkdir $rpmout $rpmout/SPECS $rpmout/BUILD $rpmout/RPMS $rpmout/SRPMS $rpmout/SOURCES
+
+      # Hacky: RPM looks for <basename>.spec inside the tarball; strip the hash.
+      stripHash "$src"
+      srcName="$strippedName"
+      # `ln' doesn't work always work: RPM requires that the file is owned by root
+      cp "$src" $rpmout/SOURCES/"$srcName"
 
       echo "%_topdir $rpmout" >> $HOME/.rpmmacros
 
-      rpmbuild -vv -ta "$srcName"
+      mkdir /tmp/build && cd /tmp/build
+      # this is less efficient than rpmbuild -ta but it actually works
+      tar xvzf "$rpmout/SOURCES/$srcName"
+      cd *
+      chown root:root -R .
+      rpmbuild -vv -ba *.spec
 
       eval "$postBuild"
     '';
