From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.clr-loader: fix build
Date: Wed, 16 Dec 2026 02:35:00 +0000
Message-ID: <603034.patch.3531c4d622dc@nixpkgs.nixlore.dev>
In-Reply-To: <603034@nixpkgs.nixlore.dev>
References: <603034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603034/commits/3531c4d622dcc9588901d0009f308325f4c6db4b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clr-loader/default.nix | 7 -------
 pkgs/development/python-modules/clr-loader/deps.json   | 4 ++--
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 309daba94c0a..de1fbb485184 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -25,12 +25,7 @@ let
     echo '<Project><PropertyGroup><Version/></PropertyGroup></Project>' > \
       Directory.Build.props
 
-    substituteInPlace example/example.csproj \
-      --replace-fail 'net8.0;netstandard2.0' 'net10.0;netstandard2.0'
-
     substituteInPlace tests/test_common.py \
-      --replace-fail 'return build_example(tmp_path_factory, "net8.0")' \
-        'return build_example(tmp_path_factory, "net10.0")' \
       --replace-fail 'def test_coreclr_properties(example_netcore: Path):' \
         'def test_coreclr_properties(example_netcore: Path, example_netstandard: Path):'
   '';
@@ -60,8 +55,6 @@ buildPythonPackage {
     postPatch
     ;
 
-  disabled = pythonAtLeast "3.14";
-
   pyproject = true;
 
   buildInputs = dotnetCorePackages.sdk_10_0.packages ++ dotnet-build.nugetDeps;
diff --git a/pkgs/development/python-modules/clr-loader/deps.json b/pkgs/development/python-modules/clr-loader/deps.json
index 1372ef815df3..e3090bdc44e9 100644
--- a/pkgs/development/python-modules/clr-loader/deps.json
+++ b/pkgs/development/python-modules/clr-loader/deps.json
@@ -20,9 +20,9 @@
     "hash": "sha256-oS7sUMzKBkLmhggqbI6eBqb1OPAipH0TDTaDaBixcwM="
   },
   {
-    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net472",
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net461",
     "version": "1.0.3",
-    "hash": "sha256-/6ClVwo5+RE5kWTQWB/93vmbXj37ql8iDlziKWm89Xw="
+    "hash": "sha256-vVIonl+4dlCQuxibOZoGR3o1DAhjAYpFW15dnkUpjMk="
   },
   {
     "pname": "NETStandard.Library",
