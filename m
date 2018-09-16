From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] beginning fixin gthings up
Date: Sun, 16 Sep 2018 16:39:32 +0000
Message-ID: <46749.patch.9b0fcdfa0a01@nixpkgs.nixlore.dev>
In-Reply-To: <46749@nixpkgs.nixlore.dev>
References: <46749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46749/commits/9b0fcdfa0a0100a1876032db19d7cff1e5d5e7da
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/monodevelop/default.nix           | 101 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   3 +-
 2 files changed, 61 insertions(+), 43 deletions(-)

diff --git a/pkgs/applications/editors/monodevelop/default.nix b/pkgs/applications/editors/monodevelop/default.nix
index 66112b3498dd..5b4d096e41da 100644
--- a/pkgs/applications/editors/monodevelop/default.nix
+++ b/pkgs/applications/editors/monodevelop/default.nix
@@ -1,69 +1,86 @@
 { stdenv, fetchurl, fetchgit, fetchNuGet
-, autoconf, automake, pkgconfig, shared-mime-info, intltool
-, glib, mono, gtk-sharp-2_0, gnome2, gnome-sharp, unzip
-, dotnetPackages
+, autoconf, automake, cmake, pkgconfig, shared-mime-info, intltool
+, glib, mono, gtk-sharp-2_0, gnome2, gnome-sharp, unzip, libssh2
+, dotnetPackages, fsharp, dotnetbuildhelpers, buildDotnetPackage, dotnet-sdk
 }:
 
-stdenv.mkDerivation rec {
-  version = "5.9.4.5";
-  revision = "8010a90f6e246b32364e3fb46ef2c9d1be9c9a2b";
+buildDotnetPackage rec {
+  version = "7.6.0.711";
+  revision = "c6720450018cb69a3da7c6d0aa0715c013783595";
   name = "monodevelop-${version}";
+  baseName = name;
 
   src = fetchurl {
     url = "https://download.mono-project.com/sources/monodevelop/${name}.tar.bz2";
-    sha256 = "0bim4bfv3zwijafl9g0cx3159zq43dlcv74mnyrda41j4p52w5ji";
+    sha256 = "1i9r6rjg3vxqf9vnyb14155lpvngjdp1qgpfpp6wswz89cyacfpv";
   };
 
-  nunit2510 = fetchurl {
-    url = "http://launchpad.net/nunitv2/2.5/2.5.10/+download/NUnit-2.5.10.11092.zip";
-    sha256 = "0k5h5bz1p2v3d0w0hpkpbpvdkcszgp8sr9ik498r1bs72w5qlwnc";
-  };
+  #nunit2510 = fetchurl {
+  #  url = "http://launchpad.net/nunitv2/2.5/2.5.10/+download/NUnit-2.5.10.11092.zip";
+  #  sha256 = "0k5h5bz1p2v3d0w0hpkpbpvdkcszgp8sr9ik498r1bs72w5qlwnc";
+  #};
 
-  postPatch = ''
-    # From https://bugzilla.xamarin.com/show_bug.cgi?id=23696#c19
+  #postPatch = ''
+  #  # From https://bugzilla.xamarin.com/show_bug.cgi?id=23696#c19
 
-    # cecil needs NUnit 2.5.10 - this is also missing from the tar
-    unzip -j ${nunit2510} -d external/cecil/Test/libs/nunit-2.5.10 NUnit-2.5.10.11092/bin/net-2.0/framework/\*
+  #  # cecil needs NUnit 2.5.10 - this is also missing from the tar
+  #  unzip -j ${nunit2510} -d external/cecil/Test/libs/nunit-2.5.10 NUnit-2.5.10.11092/bin/net-2.0/framework/\*
 
-    # the tar doesn't include the nuget binary, so grab it from github and copy it
-    # into the right place
-    cp -vfR "$(dirname $(pkg-config NuGet.Core --variable=Libraries))"/* external/nuget-binary/
-  '';
+  #  # the tar doesn't include the nuget binary, so grab it from github and copy it
+  #  # into the right place
+  #  cp -vfR "$(dirname $(pkg-config NuGet.Core --variable=Libraries))"/* external/nuget-binary/
+  #'';
 
-  # Revert this commit which broke the ability to use pkg-config to locate dlls
-  patchFlags = [ "-p2" ];
-  patches = [ ./git-revert-12d610fb3f6dce121df538e36f21d8c2eeb0a6e3.patch ];
+  ## Revert this commit which broke the ability to use pkg-config to locate dlls
+  #patchFlags = [ "-p2" ];
+  #patches = [ ./git-revert-12d610fb3f6dce121df538e36f21d8c2eeb0a6e3.patch ];
+
+  dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
-    autoconf automake shared-mime-info intltool
-    mono gtk-sharp-2_0 gnome-sharp unzip
+    autoconf automake cmake shared-mime-info fsharp intltool
+    mono gtk-sharp-2_0 gnome-sharp unzip libssh2
+    dotnet-sdk 
+    dotnetbuildhelpers
     dotnetPackages.NUnit
     dotnetPackages.NUnitRunners
     dotnetPackages.Nuget
+    dotnetPackages.FSharpCore
   ];
 
-  preConfigure = "patchShebangs ./configure";
-
-  preBuild = ''
-    cat > ./buildinfo <<EOF
-    Release ID: ${version}
-    Git revision: ${revision}
-    Build date: 1970-01-01 00:00:01
-    EOF
+  preConfigure = ''
+    patchShebangs ./configure
+    export HOME=/tmp
   '';
 
-  postInstall = ''
-    for prog in monodevelop mdtool; do
-    patch -p 0 $out/bin/$prog <<EOF
-    2a3,5
-    > export MONO_GAC_PREFIX=${gnome-sharp}:${gtk-sharp-2_0}:\$MONO_GAC_PREFIX
-    > export PATH=${mono}/bin:\$PATH
-    > export LD_LIBRARY_PATH=${stdenv.lib.makeLibraryPath [ glib gnome2.libgnomeui gnome2.gnome_vfs gnome-sharp gtk-sharp-2_0 gtk-sharp-2_0.gtk ]}:\$LD_LIBRARY_PATH
-    > 
-    EOF
-    done
+  #preBuild = ''
+  #  cat > ./buildinfo <<EOF
+  #  Release ID: ${version}
+  #  Git revision: ${revision}
+  #  Build date: 1970-01-01 00:00:01
+  #  EOF
+  #'';
+
+  #postInstall = ''
+  #  for prog in monodevelop mdtool; do
+  #  patch -p 0 $out/bin/$prog <<EOF
+  #  2a3,5
+  #  > export MONO_GAC_PREFIX=${gnome-sharp}:${gtk-sharp-2_0}:\$MONO_GAC_PREFIX
+  #  > export PATH=${mono}/bin:\$PATH
+  #  > export LD_LIBRARY_PATH=${stdenv.lib.makeLibraryPath [ glib gnome2.libgnomeui gnome2.gnome_vfs gnome-sharp gtk-sharp-2_0 gtk-sharp-2_0.gtk ]}:\$LD_LIBRARY_PATH
+  #  > 
+  #  EOF
+  #  done
 
+  #  # Without this, you get a missing DLL error any time you install an addin..
+  #  ln -sv `pkg-config nunit.core --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
+  #  ln -sv `pkg-config nunit.core.interfaces --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
+  #  ln -sv `pkg-config nunit.framework --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
+  #  ln -sv `pkg-config nunit.util --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
+  #'';
+
+  postInstall = ''
     # Without this, you get a missing DLL error any time you install an addin..
     ln -sv `pkg-config nunit.core --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
     ln -sv `pkg-config nunit.core.interfaces --variable=Libraries` $out/lib/monodevelop/AddIns/NUnit
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee25484c0d3..2698c2e3deec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17238,7 +17238,8 @@ with pkgs;
 
   monkeysphere = callPackage ../tools/security/monkeysphere { };
 
-  monodevelop = callPackage ../applications/editors/monodevelop {};
+  monodevelop = callPackage ../applications/editors/monodevelop {
+  };
 
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
