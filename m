From: "Jamie Winsor" <jamie@onemoregame.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk: add darwin support, set myself as maintainer
Date: Fri, 13 Sep 2019 21:50:09 +0000
Message-ID: <68709.patch.8aa98cf8fbbb@nixpkgs.nixlore.dev>
In-Reply-To: <68709@nixpkgs.nixlore.dev>
References: <68709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68709/commits/8aa98cf8fbbb9fdb7ef9a1e0897fe0dd90284146
X-GitHub-Login: reset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jamie Winsor <jamie@onemoregame.com>
---
 maintainers/maintainer-list.nix               | 20 ++++--
 .../compilers/dotnet/sdk/darwin/default.nix   | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 3 files changed, 84 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/sdk/darwin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f28161573dd0..a17bd6602eb8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3858,12 +3858,12 @@
     githubId = 34086;
     name = "Marc Weber";
   };
-	marenz = {
-		email = "marenz@arkom.men";
-		github = "marenz2569";
-		githubId = 12773269;
-		name = "Markus Schmidl";
-	};
+  marenz = {
+    email = "marenz@arkom.men";
+    github = "marenz2569";
+    githubId = 12773269;
+    name = "Markus Schmidl";
+  };
   markus1189 = {
     email = "markus1189@gmail.com";
     github = "markus1189";
@@ -5333,6 +5333,12 @@
     githubId = 3302;
     name = "Renzo Carbonara";
   };
+  reset = {
+    email = "jamie@onemoregame.com";
+    github = "reset";
+    name = "Jamie Winsor";
+    githubId = 54036;
+  };
   retrry = {
     email = "retrry@gmail.com";
     github = "retrry";
@@ -6649,7 +6655,7 @@
     githubId = 1525767;
     name = "Vaibhav Sagar";
   };
-  valebes = {  
+  valebes = {
     email = "valebes@gmail.com";
     github = "valebes";
     githubid = 10956211;
diff --git a/pkgs/development/compilers/dotnet/sdk/darwin/default.nix b/pkgs/development/compilers/dotnet/sdk/darwin/default.nix
new file mode 100644
index 000000000000..33665b73548c
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/sdk/darwin/default.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, fetchurl
+, darwin
+, curl
+, libcxx
+, zlib
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Security GSS CoreFoundation CoreServices;
+in
+stdenv.mkDerivation rec {
+  version = "2.2.402";
+  netCoreVersion = "2.2.7";
+  pname = "dotnet-sdk";
+
+  src = fetchurl {
+    url = "https://dotnetcli.azureedge.net/dotnet/Sdk/${version}/${pname}-${version}-osx-x64.tar.gz";
+    sha512 = "37p06fmqmym0a41j7nifmz9i8s0lnhdj7kfcz0wn0iyzakjkah6wbg1xv6vl3iq86dcnrql9qnzl2aqbazdrhm7qpgga4g4r8sryxf5";
+  };
+
+  sourceRoot = ".";
+
+  buildPhase = ''
+    runHook preBuild
+
+    find -type f -name "*.dylib" -exec install_name_tool \
+      -change /usr/lib/libSystem.B.dylib ${stdenv.cc.libc}/lib/libSystem.B.dylib \
+      -change /usr/lib/libc++.1.dylib ${libcxx}/lib/libc++.1.dylib \
+      -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib \
+      -change /usr/lib/libcurl.4.dylib ${curl}/lib/libcurl.4.dylib \
+      -change /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation \
+        ${CoreFoundation}/Library/Frameworks/CoreFoundation.framework/CoreFoundation \
+      -change /System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices \
+        ${CoreServices}/Library/Frameworks/CoreServices.framework/CoreServices \
+      -change /System/Library/Frameworks/Security.framework/Versions/A/Security \
+        ${Security}/Library/Frameworks/Security.framework/Security \
+      -change /System/Library/Frameworks/GSS.framework/Versions/A/GSS \
+        ${GSS}/Library/Frameworks/GSS.framework/GSS {} \;
+
+    install_name_tool \
+      -change /usr/lib/libc++.1.dylib ${libcxx}/lib/libc++.1.dylib \
+      -change /usr/lib/libSystem.B.dylib ${stdenv.cc.libc}/lib/libSystem.B.dylib \
+      ./dotnet
+
+    echo -n "dotnet-sdk version: "
+    ./dotnet --version
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -r ./ $out
+    ln -s $out/dotnet $out/bin/dotnet
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://dotnet.github.io/;
+    description = ".NET Core SDK ${version} with .NET Core ${netCoreVersion}";
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ reset ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44274ce08a42..bd77ec2640ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -211,7 +211,11 @@ in
 
   dotnetbuildhelpers = callPackage ../build-support/dotnetbuildhelpers { };
 
-  dotnet-sdk = callPackage ../development/compilers/dotnet/sdk { };
+  dotnet-sdk =
+    if stdenv.isDarwin then
+      callPackage ../development/compilers/dotnet/sdk/darwin { }
+    else
+      callPackage ../development/compilers/dotnet/sdk { };
 
   dispad = callPackage ../tools/X11/dispad { };
 
