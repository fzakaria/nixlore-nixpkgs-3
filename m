From: "Unknown" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 09:35:34 +0000
Message-ID: <42810.patch.fb515e7dac63@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810/commits/fb515e7dac6368e001ea1f0ea92815b2ee58d74d
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/distrobuilder/default.nix  | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index 55a8352fe77a..559c1e497592 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -1,10 +1,15 @@
 { stdenv, lib, pkgconfig, buildGoPackage, fetchFromGitHub
-, makeWrapper, coreutils, gnupg, gnutar, squashfsTools}:
+, makeWrapper, coreutils, gnupg, gnutar, squashfsTools, debootstrap
+}:
 
+let binPath = stdenv.lib.makeBinPath [
+  coreutils gnupg gnutar squashfsTools debootstrap
+];
+in
 buildGoPackage rec {
   name = "distrobuilder-${version}";
-  version = "2018_04_28";
-  rev = "406fd5fe7dec4a969ec08bdf799c8ae483d37489";
+  version = "2018_06_29";
+  rev = "e5acd73f81ad37151f3a2088fde650cea9b6a7e6";
 
   goPackagePath = "github.com/lxc/distrobuilder";
 
@@ -12,19 +17,20 @@ buildGoPackage rec {
     inherit rev;
     owner = "lxc";
     repo = "distrobuilder";
-    sha256 = "11bd600g36pf89vza9jl7fp7cjy5h67nfvhxlnwghb3z40pq9lnc";
+    sha256 = "19rc11s0paqga72jr8bziixihfv7dlkszmfk6xkg0349hzdg0gac";
   };
 
   goDeps = ./deps.nix;
 
   postInstall = ''
-    wrapProgram $bin/bin/distrobuilder --prefix PATH ":" ${stdenv.lib.makeBinPath [
-      coreutils gnupg gnutar squashfsTools
-    ]}
+    wrapProgram $bin/bin/distrobuilder --prefix PATH ":" ${binPath}
   '';
-
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
+  doCheck = true;
+  preCheck = ''
+    export PATH=$PATH:${binPath}
+  '';
   meta = with stdenv.lib; {
     description = "System container image builder for LXC and LXD";
     homepage = "https://github.com/lxc/distrobuilder";
