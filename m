From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a bunch of packages to enable editor integration with F# 4.1
Date: Sun, 30 Apr 2017 15:45:02 +0000
Message-ID: <25354.patch.f8e54064978b@nixpkgs.nixlore.dev>
In-Reply-To: <25354@nixpkgs.nixlore.dev>
References: <25354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25354/commits/f8e54064978bf660b7495ae75d83939fcabbb97d
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init: dotnetPackages.FSharpAutoComplete_0_32_0 at 0.32.0
init: dotnetPackages.FSharpCompilerCodeDom_1 at 1.0.0.1
init: dotnetPackages.FSharpCompilerService_11_0_9 at 11.0.9
init: dotnetPackages.FSharpCompilerServiceProjectCracker_11_0_9 at 11.0.9
init: dotnetPackages.FSharpData_2_3_3 at 2.3.3
init: dotnetPackages.FSharpFormatting_2_14_4 at 2.14.4
init: dotnetPackages.DotnetProjInfo at 0.6.0
init: dotnetPackages.FParsec at 1.0.2
init: dotnetPackages.FSharpLintCore at 0.7.4-beta
init: dotnetPackages.SystemReflectionMetadata at 1.4.2
init: dotnetPackages.Suave_1_1_3 at 1.1.3
---
 pkgs/top-level/dotnet-packages.nix | 121 +++++++++++++++++++++++++++++
 1 file changed, 121 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index ac4c5eaac64c..f2dfb4d76943 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -8,6 +8,7 @@
 , mono
 , monodevelop
 , fsharp
+, fsharp41
 , unzip
 , overrides ? {}
 }:
@@ -46,6 +47,13 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     outputFiles = [ "lib/net40/*" ];
   };
 
+  FSharpCompilerCodeDom_1 = fetchNuGet {
+    baseName = "FSharp.Compiler.CodeDom";
+    version = "1.0.0.1";
+    sha256 = "0751jxn8c241gd5q46c6bilwmiy4w4ih6ydw3mlybm34mqpm211m";
+    outputFiles = [ "lib/net40/*" ];
+  };
+
   FSharpCore = fetchNuGet {
     baseName = "FSharp.Core";
     version = "4.0.0.1";
@@ -130,6 +138,13 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     outputFiles = [ "lib/net40/*" ];
   };
 
+  FSharpFormatting_2_14_4 = fetchNuGet {
+    baseName = "FSharp.Formatting";
+    version = "2.14.4";
+    sha256 = "1qiyfvbxcccg6r2dhid2gnm90dnd08wyx88512rhpy0avcsgcpxh";
+    outputFiles = [ "lib/net40/*" ];
+  };
+
   NUnit3 = fetchNuGet {
     baseName = "NUnit";
     version = "3.0.1";
@@ -295,6 +310,14 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     outputFiles = [ "lib/net40/*" ];
   };
 
+  Suave_1_1_3 = fetchNuGet {
+    baseName = "Suave";
+    version = "1.1.3";
+    propagatedBuildInputs = [ FsPickler ];
+    sha256 = "02qk1g81gjkf98xi3nvmhscx7629g83d2wjdp1mqpjlgh6jgnhgs";
+    outputFiles = [ "lib/net40/*" ];
+  };
+
   # SOURCE PACKAGES
 
   Boogie = buildDotnetPackage rec {
@@ -547,6 +570,62 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  FSharpAutoComplete_0_32_0 = buildDotnetPackage rec {
+    baseName = "FSharp.AutoComplete";
+    version = "0.32.0";
+
+    src = fetchFromGitHub {
+      owner = "fsharp";
+      repo = "FSharp.AutoComplete";
+      rev = version;
+      sha256 = "093a5srrds2rw08i39d7wxhvfamdi2pk1agcvi650q5m3a30g9k5";
+    };
+
+    buildInputs = [
+      fsharp41
+      dotnetPackages.FSharpCompilerService_11_0_9
+      dotnetPackages.FSharpCompilerServiceProjectCracker_11_0_9
+      dotnetPackages.DotnetProjInfo
+      dotnetPackages.FParsec
+      dotnetPackages.FSharpLintCore
+      dotnetPackages.SystemCollectionsImmutable131
+      dotnetPackages.SystemReflectionMetadata
+      dotnetPackages.Suave_1_1_3
+      dotnetPackages.NewtonsoftJson
+      dotnetPackages.NDeskOptions
+    ];
+
+    preBuild = ''
+      rm -rf packages
+      mkdir packages
+      ln -s ${dotnetPackages.DotnetProjInfo}/lib/dotnet/Dotnet.ProjInfo packages/Dotnet.ProjInfo
+      ln -s ${dotnetPackages.FParsec}/lib/dotnet/FParsec packages/FParsec
+      ln -s ${dotnetPackages.FSharpCompilerService_11_0_9}/lib/dotnet/FSharp.Compiler.Service packages/FSharp.Compiler.Service
+      ln -s ${dotnetPackages.FSharpCompilerServiceProjectCracker_11_0_9}/lib/dotnet/FSharp.Compiler.Service.ProjectCracker packages/FSharp.Compiler.Service.ProjectCracker
+      ln -s ${dotnetPackages.FSharpLintCore}/lib/dotnet/FSharpLint.Core packages/FSharpLint.Core
+      ln -s ${dotnetPackages.SystemCollectionsImmutable131}/lib/dotnet/System.Collections.Immutable packages/System.Collections.Immutable
+      ln -s ${dotnetPackages.SystemReflectionMetadata}/lib/dotnet/System.Reflection.Metadata packages/System.Reflection.Metadata
+      ln -s ${dotnetPackages.Suave_1_1_3}/lib/dotnet/Suave packages/Suave
+    '';
+
+    outputFiles = [ "src/FsAutoComplete/bin/Release/*" ];
+
+    dontStrip = true;
+
+    meta = {
+      description = "An interface to the FSharp.Compiler.Service project";
+      longDescription = ''
+        This project provides a command-line interface to the
+        FSharp.Compiler.Service project. It is intended to be used as a backend
+        service for rich editing or 'intellisense' features for editors.
+        '';
+      homepage = https://github.com/fsharp/FSharp.AutoComplete;
+      license = stdenv.lib.licenses.asl20;
+      maintainers = with stdenv.lib.maintainers; [ obadz ];
+      platforms = with stdenv.lib.platforms; linux;
+    };
+  };
+
   FSharpCompilerService = buildDotnetPackage rec {
     baseName = "FSharp.Compiler.Service";
     version = "0.0.90";
@@ -574,6 +653,41 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  FSharpCompilerService_11_0_9 = fetchNuGet {
+    baseName = "FSharp.Compiler.Service";
+    version = "11.0.9";
+    sha256 = "196kd8w7i61l85bdh7as012f46spaniizcsnfvhw0qn7ggbk1rz2";
+    outputFiles = [ "*" ];
+  };
+
+  FSharpCompilerServiceProjectCracker_11_0_9 = fetchNuGet {
+    baseName = "FSharp.Compiler.Service.ProjectCracker";
+    version = "11.0.9";
+    sha256 = "13hvyqwqam00q5lrfqdab2whkwzv6scv29j6q44x6845zqs2lcfx";
+    outputFiles = [ "*" ];
+  };
+
+  FSharpLintCore = fetchNuGet {
+    baseName = "FSharpLint.Core";
+    version = "0.7.4-beta";
+    sha256 = "08y84dq377qs0a020kmd8lyliqjyahyirkflx45j3hyhxa20y5zh";
+    outputFiles = [ "*" ];
+  };
+
+  DotnetProjInfo = fetchNuGet {
+    baseName = "Dotnet.ProjInfo";
+    version = "0.6.0";
+    sha256 = "1fiw7x98rzib7vv5maqhj9il0yfbzg0iy6rsrl4fmkl42xra5p8h";
+    outputFiles = [ "*" ];
+  };
+
+  FParsec = fetchNuGet {
+    baseName = "FParsec";
+    version = "1.0.2";
+    sha256 = "0rwzkyn0zhhiiyfyz6jlzwj8gsf8mi1rarw4m479z1z25sb3y415";
+    outputFiles = [ "*" ];
+  };
+
   FSharpData = buildDotnetPackage rec {
     baseName = "FSharp.Data";
     version = "2.2.3";
@@ -618,6 +732,13 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  FSharpData_2_3_3 = fetchNuGet {
+    baseName = "FSharp.Data";
+    version = "2.3.3";
+    sha256 = "1cwx7asnfn8390r3ljyxn6ri4bnh77qqa15zk476v7rscr3351v8";
+    outputFiles = [ "*" ];
+  };
+
   # FSharpxExtras = buildDotnetPackage rec {
   #   baseName = "FSharpx.Extras";
   #   version = "1.8.41";
