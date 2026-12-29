From: "James Beddek" <telans@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] luarenamer: 5.10.1 -> 6.4.4+abstr.6.0.1
Date: Tue, 29 Dec 2026 11:50:20 +0000
Message-ID: <608900.patch.ece2e9b35941@nixpkgs.nixlore.dev>
In-Reply-To: <608900@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900/commits/ece2e9b35941ef5b213a34239912bcc79728d2d9
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/lu/luarenamer/deps.json   | 98 ++++++++++++++++++++++----
 pkgs/by-name/lu/luarenamer/nozip.patch | 35 ---------
 pkgs/by-name/lu/luarenamer/package.nix | 31 ++++----
 3 files changed, 103 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/lu/luarenamer/nozip.patch

diff --git a/pkgs/by-name/lu/luarenamer/deps.json b/pkgs/by-name/lu/luarenamer/deps.json
index e2152a081e39..053a292ccdce 100644
--- a/pkgs/by-name/lu/luarenamer/deps.json
+++ b/pkgs/by-name/lu/luarenamer/deps.json
@@ -1,32 +1,102 @@
 [
+  {
+    "pname": "dotnet-stryker",
+    "version": "5.0.0",
+    "hash": "sha256-u8Fcp+dl+FBga0IHId4gtdy7qiSqeSDwypyuusedhvU="
+  },
+  {
+    "pname": "KeraLua",
+    "version": "1.4.11",
+    "hash": "sha256-Y0jwi55yGYzgD5afMrSl8ShKL6rjeWXwjHwTJMLrwdw="
+  },
   {
     "pname": "KeraLua",
-    "version": "1.4.5",
-    "hash": "sha256-O3ozcLw1IVc6ssc3SZfPIvp5s0+xLyLuTZw6qrjyEyE="
+    "version": "1.4.9",
+    "hash": "sha256-xR8Ram6RX6B2kd+KYpa6URIzOW6SGrKLU33yi1nv5UU="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "18.9.6",
+    "hash": "sha256-SfI7oblzSF+GgTbto5QGG7idQnwa+RKg//oMlgcuYJ0="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "8.0.0",
-    "hash": "sha256-+qIDR8hRzreCHNEDtUcPfVHQdurzWPo/mqviCH78+EQ="
+    "pname": "Microsoft.Build.Utilities.Core",
+    "version": "18.9.6",
+    "hash": "sha256-fmkIl/ew6yQ5VxcwfU8E+6HnToCK+y8X0lxG5nxjHkk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+    "version": "10.0.14",
+    "hash": "sha256-eaweSAmGYrBSKR5eCCnTf476Zae1RCfsEFQWmVlcrd8="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+    "version": "10.0.14",
+    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
+  },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.9.6",
+    "hash": "sha256-R/dIYS0jMyMLJDNnhvbKz3KnmFaNmsDiEw/MIUlTef4="
+  },
+  {
+    "pname": "Namotion.Reflection",
+    "version": "3.5.0",
+    "hash": "sha256-jNvNITZf2U+NQ60uMOLy7Y3Yobl0gjZl/1Xc9z6GvqI="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "NJsonSchema",
+    "version": "11.6.1",
+    "hash": "sha256-sRzsGJ/avvIKouPPWZB+1grnrcWCVwue8JrVn2lRcd4="
+  },
+  {
+    "pname": "NJsonSchema.Annotations",
+    "version": "11.6.1",
+    "hash": "sha256-IYHI+WMRbIJ8/bovEvoqmM0rJlK7gUVchPJYi8m/41o="
   },
   {
     "pname": "NLua",
-    "version": "1.7.5",
-    "hash": "sha256-1s8cc1RqKnfwafhxpBhOdkr8ZteNjt5fBN2sfLy4e5k="
+    "version": "1.7.9",
+    "hash": "sha256-XXZjb1iwRA8nknK2kjO+dWrQf9oIAU6lKOzXcxrKYNI="
+  },
+  {
+    "pname": "Shoko.Abstractions",
+    "version": "6.0.1",
+    "hash": "sha256-ynZTDBGkq2rheNEuKK6S8RLLqfGTzUm0f/66chG0lOI="
+  },
+  {
+    "pname": "Shoko.BuildTools",
+    "version": "0.9.2",
+    "hash": "sha256-bIuIEYphP8Ntj7UBX5Wvhgeep1miEewIJHS4vdqkpT8="
+  },
+  {
+    "pname": "Shoko.BuildTools.Targets",
+    "version": "0.8.1",
+    "hash": "sha256-onoXHrxeyMNgcv73zR/RnCuh7yXi+dcJUMDeOlzqQBE="
+  },
+  {
+    "pname": "System.Configuration.ConfigurationManager",
+    "version": "10.0.8",
+    "hash": "sha256-6FF/OGPRewqc3lGehKbKvr/hykiChtXcgOvJAt0hg6k="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "10.0.8",
+    "hash": "sha256-bOSqKzHaZsJz+gDbWFbaJzY8PqLKywEEBxleFJgUztw="
   },
   {
-    "pname": "Shoko.Plugin.Abstractions",
-    "version": "5.2.0",
-    "hash": "sha256-tNLOeum4rc30OEWRiH1zTzLk5+1MfSEOfvkON1MU/SY="
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "10.0.8",
+    "hash": "sha256-GYRQSkRnDWytMIQcoNrAVbJda5nzfbtg1HJuwRZVxH0="
   }
 ]
diff --git a/pkgs/by-name/lu/luarenamer/nozip.patch b/pkgs/by-name/lu/luarenamer/nozip.patch
deleted file mode 100644
index 4275043d6611..000000000000
--- a/pkgs/by-name/lu/luarenamer/nozip.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/LuaRenamer/LuaRenamer.csproj b/LuaRenamer/LuaRenamer.csproj
-index c4f0508..b9e001c 100644
---- a/LuaRenamer/LuaRenamer.csproj
-+++ b/LuaRenamer/LuaRenamer.csproj
-@@ -33,30 +33,4 @@
-         </None>
-     </ItemGroup>
- 
--    <Target Name="GetGitAssemblyVersion" BeforeTargets="GetAssemblyVersion">
--        <Exec Command="git describe --match &quot;v[0-9]*.[0-9]*.[0-9]*&quot; --tags --abbrev=7 --long --dirty --always" ConsoleToMsBuild="true">
--            <Output TaskParameter="ConsoleOutput" PropertyName="GitInfo" />
--        </Exec>
--
--        <PropertyGroup Condition="$([System.Text.RegularExpressions.Regex]::IsMatch('$(GitInfo)', '\d+\.\d+\.\d+'))">
--            <Version>$([System.Text.RegularExpressions.Regex]::Match('$(GitInfo)', '\d+\.\d+\.\d+'))</Version>
--            <InformationalVersion>$(GitInfo)</InformationalVersion>
--        </PropertyGroup>
--    </Target>
--
--    <Target Name="PackageForRelease" AfterTargets="Publish">
--        <PropertyGroup>
--            <ZipDir>$(PublishDir)ZipDir/</ZipDir>
--            <ZipDestination>$(PublishDir)../$(ProjectName)_$([MSBuild]::ValueOrDefault("$(RuntimeIdentifier)","Portable"))_$(GitInfo).zip</ZipDestination>
--        </PropertyGroup>
--
--        <ItemGroup>
--            <ZipOut Include="$(PublishDir)**/*" />
--        </ItemGroup>
--
--        <Copy SourceFiles="@(ZipOut)" DestinationFolder="$(ZipDir)$(ProjectName)/%(RecursiveDir)" />
--        <ZipDirectory SourceDirectory="$(ZipDir)" DestinationFile="$(ZipDestination)" Overwrite="true" />
--        <RemoveDir Directories="$(ZipDir)" />
--    </Target>
--
- </Project>
diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
index a07b0d64f1fb..9074a386e6d8 100644
--- a/pkgs/by-name/lu/luarenamer/package.nix
+++ b/pkgs/by-name/lu/luarenamer/package.nix
@@ -5,35 +5,42 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
-  dotnet-sdk_8,
-  dotnet-aspnetcore_8,
+  dotnet-sdk_10,
+  dotnet-aspnetcore_10,
   nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "luarenamer";
-  version = "5.10.1";
+  version = "6.4.4+abstr.6.0.1";
 
   src = fetchFromGitHub {
     owner = "Mik1ll";
     repo = "LuaRenamer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZN7o9q3APgc7vL+IRpk6Phd0Btpzyqdp53aoGp6sA8o=";
+    hash = "sha256-F0m3lAy4hcyXwQipYgrPPdNU8KlkCZLKzKLahstiiTs=";
   };
 
-  patches = [
-    ./nozip.patch
-  ];
-
-  dotnet-sdk = dotnet-sdk_8;
-  dotnet-runtime = dotnet-aspnetcore_8;
+  dotnet-sdk = dotnet-sdk_10;
+  dotnet-runtime = dotnet-aspnetcore_10;
 
   nugetDeps = ./deps.json;
   projectFile = "LuaRenamer/LuaRenamer.csproj";
 
+  # The tag ends in the version of Shoko.Abstractions it was built for. Without
+  # this, Shoko reads that as part of the version and sees a development build.
+  preConfigure = ''
+    versionForDotnet=${lib.head (lib.splitString "+" finalAttrs.version)}
+  '';
+
   executables = [ ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      ''v([0-9]+\.[0-9]+\.[0-9]+\+abstr\.[0-9]+\.[0-9]+\.[0-9]+)$''
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/Mik1ll/LuaRenamer";
@@ -44,6 +51,6 @@ buildDotnetModule (finalAttrs: {
       lib.licenses.lgpl3
     ];
     maintainers = with lib.maintainers; [ nanoyaki ];
-    inherit (dotnet-sdk_8.meta) platforms;
+    inherit (dotnet-sdk_10.meta) platforms;
   };
 })
