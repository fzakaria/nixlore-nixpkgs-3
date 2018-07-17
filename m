From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] msbuild: init at 15.6
Date: Tue, 17 Jul 2018 17:16:22 +0000
Message-ID: <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680/commits/e97256adbf4d51ca28ee88d01855948c07e3e9ab
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/mono/generic-cmake.nix          |  4 +++
 .../tools/build-managers/msbuild/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/msbuild/default.nix

diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
index c8afd0dcc906..be3df347b84a 100644
--- a/pkgs/development/compilers/mono/generic-cmake.nix
+++ b/pkgs/development/compilers/mono/generic-cmake.nix
@@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
   # [1] https://github.com/mono/mono/blob/master/scripts/gmcs.in
   + ''
     ln -s $out/bin/mcs $out/bin/gmcs
+  ''
+  # Make MSBuild stop complaining
+  + ''
+    cp $out/lib/mono/xbuild/14.0/Microsoft.Common.props $out/lib/mono/xbuild/15.0/Microsoft.Common.props
   '';
 
   inherit enableParallelBuilding;
diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
new file mode 100644
index 000000000000..08931b2edfc1
--- /dev/null
+++ b/pkgs/development/tools/build-managers/msbuild/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, mono, dpkg }:
+
+stdenv.mkDerivation rec {
+  name = "msbuild-${version}";
+  version = "15.6";
+
+  src = fetchurl {
+    url = "https://download.mono-project.com/repo/ubuntu/pool/main/m/msbuild/msbuild_15.6+xamarinxplat.2018.01.17.14.14-0xamarin2+ubuntu1404b1_all.deb";
+    sha256 = "0jgw80p9dr9mi40i8vy22y3b5d4byr26s9gvs5xjjgdzqdrlj9fm";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  unpackPhase = "dpkg-deb -x $src .";
+  installPhase = "
+    substituteInPlace usr/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono --replace /usr/lib/mono/msbuild/15.0/bin/MSBuild.dll '$(dirname $0)/../usr/lib/mono/msbuild/15.0/bin/MSBuild.dll'
+    mv usr/bin .
+    cp -r . $out
+    rm $out/env-vars
+    cp -r ${mono}/lib/mono/msbuild/15.0/bin/Roslyn $out/usr/lib/mono/msbuild/15.0/bin/Roslyn
+    cp -r ${mono}/lib/mono/4.5 $out/usr/lib/mono/4.5
+  ";
+
+  meta = with stdenv.lib; {
+    description = "The Microsoft Build Engine (MSBuild) is the build platform for .NET and Visual Studio";
+    homepage = https://github.com/Microsoft/msbuild;
+    license = licenses.mit;
+    maintainers = with maintainers; [ leo60228 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d2d5aaa565..b99a76ba537c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6966,6 +6966,8 @@ with pkgs;
 
   monoDLLFixer = callPackage ../build-support/mono-dll-fixer { };
 
+  msbuild = callPackage ../development/tools/build-managers/msbuild { };
+
   mozart-binary = callPackage ../development/compilers/mozart/binary.nix { };
   mozart = mozart-binary;
 
