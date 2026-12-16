From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pythonnet: 3.0.5 -> 3.2.1
Date: Wed, 16 Dec 2026 02:35:01 +0000
Message-ID: <603034.patch.9451b03f503d@nixpkgs.nixlore.dev>
In-Reply-To: <603034@nixpkgs.nixlore.dev>
References: <603034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603034/commits/9451b03f503dedd7b633e2a8ce39b8ea5e076c9e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonnet/default.nix      |  13 +-
 .../python-modules/pythonnet/deps.json        | 114 +++++-------------
 2 files changed, 31 insertions(+), 96 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 8c22e5b767a7..2a21cb83e19f 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -10,16 +10,17 @@
   buildDotnetModule,
   clr-loader,
   setuptools,
+  pyproject-parser,
 }:
 
 let
   pname = "pythonnet";
-  version = "3.0.5";
+  version = "3.2.1";
   src = fetchFromGitHub {
     owner = "pythonnet";
     repo = "pythonnet";
     tag = "v${version}";
-    hash = "sha256-3LBrV/cQrXFKMFE1rCalDsPZ3rOY7RczqXoryMoVi14=";
+    hash = "sha256-hE0dDcbImBPS6/aZlRHkziKBE+REtso3g14Tqs6vucc=";
   };
 
   # This buildDotnetModule is used only to get nuget sources, the actual
@@ -35,8 +36,6 @@ in
 buildPythonPackage {
   inherit pname version src;
 
-  disabled = pythonAtLeast "3.14";
-
   pyproject = true;
 
   postPatch = ''
@@ -48,11 +47,6 @@ buildPythonPackage {
     substituteInPlace Directory.Build.props \
       --replace-fail '</PropertyGroup>' $'  <RunAnalyzers>false</RunAnalyzers>\n  </PropertyGroup>'
 
-    # Tests (run with --runtime=coreclr) need a CoreCLR target; net6.0 requires a
-    # runtime that isn't shipped with the .NET 10 SDK, so target net10.0 instead.
-    substituteInPlace src/testing/Python.Test.csproj \
-      --replace-fail 'netstandard2.0;net6.0' 'netstandard2.0;net10.0'
-
     substituteInPlace tests/conftest.py \
       --replace-fail '        # fw = "net6.0"' '        fw = "net10.0"'
   '';
@@ -62,6 +56,7 @@ buildPythonPackage {
   nativeBuildInputs = [
     setuptools
     dotnet-sdk_10
+    pyproject-parser
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pythonnet/deps.json b/pkgs/development/python-modules/pythonnet/deps.json
index f5702d026842..52bc96de75c0 100644
--- a/pkgs/development/python-modules/pythonnet/deps.json
+++ b/pkgs/development/python-modules/pythonnet/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "1.1.1",
-    "hash": "sha256-PHxHmsCty8Si5dCUQSizeHkJrHa9+j2nRsg6Sz+5Za0="
+    "version": "10.0.405",
+    "hash": "sha256-4eezFzmpMHDAdEodplldR04ZiSigFRqKyzNo0ISxPEk="
   },
   {
     "pname": "Microsoft.CSharp",
@@ -16,28 +16,23 @@
   },
   {
     "pname": "Microsoft.Net.Compilers.Toolset",
-    "version": "4.0.1",
-    "hash": "sha256-ggMXdMrFuMLk0KapaO/BrrM9YgOcJO3hNU1+WW1b0iI="
+    "version": "5.13.0",
+    "hash": "sha256-ly1oKfeQN33nSQaXb8yxtLw2DBTqRQwO/4xy1OA5imw="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
     "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
-  {
-    "pname": "Microsoft.NETCore.Targets",
-    "version": "1.1.0",
-    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
-  },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "1.1.1",
-    "hash": "sha256-b4FaNFneDVDbvJVX1iNyhhLTrnxUfnmyypeJr47GbXY="
+    "version": "10.0.405",
+    "hash": "sha256-a47Vv6hctCZ6N156OUUF7tgG8wafkL9pKPQ8t9lmSJ4="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "1.1.1",
-    "hash": "sha256-3hc9ym5ReONp00ruCKio/Ka1gYXo/jDlUHtfK1wZPiU="
+    "version": "10.0.405",
+    "hash": "sha256-oEqlHB3zpo7UC7rTnMMzECVhM5vOJ2bvKhsCoHfPZCg="
   },
   {
     "pname": "NETStandard.Library",
@@ -45,93 +40,38 @@
     "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
   },
   {
-    "pname": "NonCopyableAnalyzer",
-    "version": "0.7.0",
-    "hash": "sha256-QLb/z/unodJs7qTtCTwYMp0d8XmPq5usG3O6Ua4ZPss="
-  },
-  {
-    "pname": "runtime.any.System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
-  },
-  {
-    "pname": "runtime.any.System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
-    "pname": "runtime.any.System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
+    "pname": "System.IO.Hashing",
+    "version": "10.0.16",
+    "hash": "sha256-UU99o5qS0crvlZt3Q5+8KKBiVZvyf3U8X8/HFLWASLo="
   },
   {
-    "pname": "runtime.any.System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
   {
-    "pname": "runtime.any.System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
-  },
-  {
-    "pname": "runtime.any.System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
-  },
-  {
-    "pname": "runtime.native.System",
-    "version": "4.3.0",
-    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
-  },
-  {
-    "pname": "runtime.unix.System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
-  },
-  {
-    "pname": "System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
-  },
-  {
-    "pname": "System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
-  },
-  {
-    "pname": "System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
     "pname": "System.Reflection.Emit",
-    "version": "4.3.0",
-    "hash": "sha256-5LhkDmhy2FkSxulXR+bsTtMzdU3VyyuZzsxp7/DwyIU="
+    "version": "4.7.0",
+    "hash": "sha256-Fw/CSRD+wajH1MqfKS3Q/sIrUH7GN4K+F+Dx68UPNIg="
   },
   {
     "pname": "System.Reflection.Emit.ILGeneration",
-    "version": "4.3.0",
-    "hash": "sha256-mKRknEHNls4gkRwrEgi39B+vSaAz/Gt3IALtS98xNnA="
-  },
-  {
-    "pname": "System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
-  },
-  {
-    "pname": "System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
-  },
-  {
-    "pname": "System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+    "version": "4.7.0",
+    "hash": "sha256-GUnQeGo/DtvZVQpFnESGq7lJcjB30/KnDY7Kd2G/ElE="
   },
   {
-    "pname": "System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
   }
 ]
