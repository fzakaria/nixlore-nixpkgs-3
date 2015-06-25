From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet: package FsControl and FSharpPlus
Date: Thu, 25 Jun 2015 08:31:54 +0000
Message-ID: <8499.patch.3d9cf49ec771@nixpkgs.nixlore.dev>
In-Reply-To: <8499@nixpkgs.nixlore.dev>
References: <8499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8499/commits/3d9cf49ec771319562d5863555f3bc4e15b281aa
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index bef3f9c0a01b..cae0175d4853 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -259,6 +259,32 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  FsControl = buildDotnetPackage rec {
+    baseName = "FsControl";
+    version = builtins.substring 0 10 rev;
+    rev = "8196a29201ffe519484a036d1f381223edf2af4a";
+
+    src = fetchFromGitHub {
+      owner = "gmpl";
+      repo = "FsControl";
+      inherit rev;
+      sha256 = "1lh8k57d7bank39910cpa58yhfg5447ic5pncq00br9m5v0fpy15";
+    };
+
+    buildInputs = [ fsharp ];
+
+    xBuildFiles = [ "FsControl.BaseLib/FsControl.BaseLib.csproj" "FsControl.Core/FsControl.Core.fsproj" ];
+    outputFiles = [ "FsControl.BaseLib/bin/Release/*" "FsControl.Core/bin/Release/*" ];
+
+    meta = {
+      description = "FsControl is an overload library for F#";
+      homepage = "https://github.com/gmpl/FsControl";
+      license = stdenv.lib.licenses.asl20;
+      maintainers = with stdenv.lib.maintainers; [ obadz ];
+      platforms = with stdenv.lib.platforms; linux;
+    };
+  };
+
   FSharpAutoComplete = buildDotnetPackage rec {
     baseName = "FSharp.AutoComplete";
     version = "0.18.2";
@@ -364,6 +390,41 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
   };
 
+  FSharpPlus = buildDotnetPackage rec {
+    baseName = "FSharpPlus";
+    version = builtins.substring 0 10 rev;
+    rev = "0f0550000077cb9da3f340612a84911e92c1a790";
+
+    src = fetchFromGitHub {
+      owner = "gmpl";
+      repo = "FSharpPlus";
+      inherit rev;
+      sha256 = "115dlq9lfky2csg0jhdncjlmdla6hr58f5w8zflyz1h5svfskn2y";
+    };
+
+    buildInputs = [
+      fsharp
+      dotnetPackages.FsControl
+    ];
+
+    preConfigure = ''
+      sed -i \
+        -e s,'<DownloadNuGetExe>true</DownloadNuGetExe>','<DownloadNuGetExe>false</DownloadNuGetExe>', \
+        -e s,'<Error Condition=.*Unable to locate .*/>',, \
+        .nuget/NuGet.targets
+    '';
+
+    outputFiles = [ "build/*" ];
+
+    meta = {
+      description = "FSharpPlus contains some extensions for F# using FsControl";
+      homepage = "https://github.com/gmpl/FSharpPlus";
+      license = stdenv.lib.licenses.asl20;
+      maintainers = with stdenv.lib.maintainers; [ obadz ];
+      platforms = with stdenv.lib.platforms; linux;
+    };
+  };
+
   # FSharpxExtras = buildDotnetPackage rec {
   #   baseName = "FSharpx.Extras";
   #   version = "1.8.41";
