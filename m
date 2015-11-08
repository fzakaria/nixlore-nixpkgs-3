From: "karsten gebbert" <k@ioctl.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsharp: 3.1.2.5 -> 4.0.0.4
Date: Sun, 08 Nov 2015 20:44:55 +0000
Message-ID: <10900.patch.5b9de55c2643@nixpkgs.nixlore.dev>
In-Reply-To: <10900@nixpkgs.nixlore.dev>
References: <10900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10900/commits/5b9de55c26434beae5d4e5f6062b35b46c4c3d95
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fsharp/default.nix |  6 +-
 pkgs/top-level/dotnet-packages.nix            | 94 ++++++++++---------
 2 files changed, 52 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/compilers/fsharp/default.nix b/pkgs/development/compilers/fsharp/default.nix
index 11bae06fc749..12df5721cc4c 100644
--- a/pkgs/development/compilers/fsharp/default.nix
+++ b/pkgs/development/compilers/fsharp/default.nix
@@ -4,15 +4,17 @@
 
 stdenv.mkDerivation rec {
   name = "fsharp-${version}";
-  version = "3.1.2.5";
+  version = "4.0.0.4";
 
   src = fetchurl {
     url = "https://github.com/fsharp/fsharp/archive/${version}.tar.gz";
-    sha256 = "1j6lnzvhj8fj1csb9am9xcrmmph6v3jyangkq8n1yp3dr6yxqzh1";
+    sha256 = "1m9pwr4xjl3ikaf3pzsa4pb3pr533xa0v34y2cy4pjcc6j0f71av";
   };
 
   buildInputs = [ mono pkgconfig dotnetbuildhelpers autoconf automake which ];
+
   configurePhase = ''
+    sed -i '988d' src/FSharpSource.targets
     substituteInPlace ./autogen.sh --replace "/usr/bin/env sh" "/bin/sh"
     ./autogen.sh --prefix $out
   '';
diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 1f22ea09288d..b66a37c69351 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -452,60 +452,62 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
-  MonoDevelopFSharpBinding = buildDotnetPackage rec {
-    baseName = "MonoDevelop.FSharpBinding";
-    version = "git-a09c8185eb";
+  # MonoDevelopFSharpBinding = buildDotnetPackage rec {
+  #   baseName = "MonoDevelop.FSharpBinding";
+  #   version = "git-a09c8185eb";
 
-    src = fetchFromGitHub {
-      owner = "fsharp";
-      repo = "fsharpbinding";
-      rev = "a09c8185ebf23fe2f7d22b14b4af2e3268d4f011";
-      sha256 = "1zp5gig42s1h681kch0rw5ykbbj0mcsmdvpyz1319wy9s7n2ng91";
-    };
+  #   broken = true;
 
-    buildInputs = [
-      fsharp
-      monodevelop
-      pkgs.gtk-sharp
-      pkgs.gnome-sharp
-      dotnetPackages.ExtCore
-      dotnetPackages.FSharpCompilerService
-      dotnetPackages.FSharpCompilerCodeDom
-      dotnetPackages.FSharpAutoComplete
-      dotnetPackages.Fantomas
-    ];
+  #   src = fetchFromGitHub {
+  #     owner = "fsharp";
+  #     repo = "fsharpbinding";
+  #     rev = "a09c8185ebf23fe2f7d22b14b4af2e3268d4f011";
+  #     sha256 = "1zp5gig42s1h681kch0rw5ykbbj0mcsmdvpyz1319wy9s7n2ng91";
+  #   };
 
-    patches = [
-      ../development/dotnet-modules/patches/monodevelop-fsharpbinding.references.patch
-      ../development/dotnet-modules/patches/monodevelop-fsharpbinding.addin-xml.patch
-    ];
+  #   buildInputs = [
+  #     fsharp
+  #     monodevelop
+  #     pkgs.gtk-sharp
+  #     pkgs.gnome-sharp
+  #     dotnetPackages.ExtCore
+  #     dotnetPackages.FSharpCompilerService
+  #     dotnetPackages.FSharpCompilerCodeDom
+  #     dotnetPackages.FSharpAutoComplete
+  #     dotnetPackages.Fantomas
+  #   ];
 
-    preConfigure = ''
-      substituteInPlace monodevelop/configure.fsx --replace /usr/lib/monodevelop ${monodevelop}/lib/monodevelop
-      substituteInPlace monodevelop/configure.fsx --replace bin/MonoDevelop.exe ../../bin/monodevelop
-      (cd monodevelop; fsharpi ./configure.fsx)
-    '';
+  #   patches = [
+  #     ../development/dotnet-modules/patches/monodevelop-fsharpbinding.references.patch
+  #     ../development/dotnet-modules/patches/monodevelop-fsharpbinding.addin-xml.patch
+  #   ];
 
-    # This will not work as monodevelop probably looks in absolute nix store path rather than path
-    # relative to its executable. Need to ln -s /run/current-system/sw/lib/dotnet/MonoDevelop.FSharpBinding
-    # ~/.local/share/MonoDevelop-5.0/LocalInstall/Addins/ to install until we have a better way
+  #   preConfigure = ''
+  #     substituteInPlace monodevelop/configure.fsx --replace /usr/lib/monodevelop ${monodevelop}/lib/monodevelop
+  #     substituteInPlace monodevelop/configure.fsx --replace bin/MonoDevelop.exe ../../bin/monodevelop
+  #     (cd monodevelop; fsharpi ./configure.fsx)
+  #   '';
 
-    # postInstall = ''
-    #   mkdir -p "$out/lib/monodevelop/AddIns"
-    #   ln -sv "$out/lib/dotnet/${baseName}" "$out/lib/monodevelop/AddIns"
-    # '';
+  #   # This will not work as monodevelop probably looks in absolute nix store path rather than path
+  #   # relative to its executable. Need to ln -s /run/current-system/sw/lib/dotnet/MonoDevelop.FSharpBinding
+  #   # ~/.local/share/MonoDevelop-5.0/LocalInstall/Addins/ to install until we have a better way
 
-    xBuildFiles = [ "monodevelop/MonoDevelop.FSharpBinding/MonoDevelop.FSharp.mac-linux.fsproj" ];
-    outputFiles = [ "monodevelop/bin/mac-linux/Release/*" ];
+  #   # postInstall = ''
+  #   #   mkdir -p "$out/lib/monodevelop/AddIns"
+  #   #   ln -sv "$out/lib/dotnet/${baseName}" "$out/lib/monodevelop/AddIns"
+  #   # '';
 
-    meta = {
-      description = "F# addin for MonoDevelop 5.9";
-      homepage = "https://github.com/fsharp/fsharpbinding/tree/5.9";
-      license = stdenv.lib.licenses.asl20;
-      maintainers = with stdenv.lib.maintainers; [ obadz ];
-      platforms = with stdenv.lib.platforms; linux;
-    };
-  };
+  #   xBuildFiles = [ "monodevelop/MonoDevelop.FSharpBinding/MonoDevelop.FSharp.mac-linux.fsproj" ];
+  #   outputFiles = [ "monodevelop/bin/mac-linux/Release/*" ];
+
+  #   meta = {
+  #     description = "F# addin for MonoDevelop 5.9";
+  #     homepage = "https://github.com/fsharp/fsharpbinding/tree/5.9";
+  #     license = stdenv.lib.licenses.asl20;
+  #     maintainers = with stdenv.lib.maintainers; [ obadz ];
+  #     platforms = with stdenv.lib.platforms; linux;
+  #   };
+  # };
 
   NDeskOptions = stdenv.mkDerivation rec {
     baseName = "NDesk.Options";
