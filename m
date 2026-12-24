From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depotdownloader: dotnet 9 -> 10
Date: Thu, 24 Dec 2026 20:18:11 +0000
Message-ID: <607019.patch.bae616310dd4@nixpkgs.nixlore.dev>
In-Reply-To: <607019@nixpkgs.nixlore.dev>
References: <607019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607019/commits/bae616310dd4a6b8fe9afa32dc7ee8da7104bfa5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depotdownloader/deps.json   | 20 --------------------
 pkgs/by-name/de/depotdownloader/package.nix | 11 +++++++++--
 2 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/de/depotdownloader/deps.json b/pkgs/by-name/de/depotdownloader/deps.json
index 1eaf8335e93a..8cf2a3588694 100644
--- a/pkgs/by-name/de/depotdownloader/deps.json
+++ b/pkgs/by-name/de/depotdownloader/deps.json
@@ -1,14 +1,4 @@
 [
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "5.0.0",
-    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
-  },
-  {
-    "pname": "Microsoft.Win32.Registry",
-    "version": "5.0.0",
-    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
-  },
   {
     "pname": "Microsoft.Windows.CsWin32",
     "version": "0.3.183",
@@ -54,16 +44,6 @@
     "version": "9.0.4",
     "hash": "sha256-rbcQzEncB3VuUZIcsE1tq30suf5rvRE4HkE+0lR/skU="
   },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "5.0.0",
-    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
-  },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "5.0.0",
-    "hash": "sha256-CBOQwl9veFkrKK2oU8JFFEiKIh/p+aJO+q9Tc2Q/89Y="
-  },
   {
     "pname": "ZstdSharp.Port",
     "version": "0.8.5",
diff --git a/pkgs/by-name/de/depotdownloader/package.nix b/pkgs/by-name/de/depotdownloader/package.nix
index 108ef26ed1f5..780aa10eafd9 100644
--- a/pkgs/by-name/de/depotdownloader/package.nix
+++ b/pkgs/by-name/de/depotdownloader/package.nix
@@ -16,10 +16,17 @@ buildDotnetModule rec {
     hash = "sha256-zduNWIQi+ItNSh9RfRfY0giIw/tMQIMRh9woUzQ5pJw=";
   };
 
+  postPatch = ''
+    substituteInPlace DepotDownloader/DepotDownloader.csproj \
+      --replace-fail '<TargetFramework>net9.0</' '<TargetFramework>net10.0</'
+    substituteInPlace global.json \
+      --replace-fail '"9.0.100"' '"10.0.100"'
+  '';
+
   projectFile = "DepotDownloader.sln";
   nugetDeps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
-  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
   passthru.updateScript = ./update.sh;
 
