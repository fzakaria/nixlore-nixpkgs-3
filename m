From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celeste64: dotnet 8 -> 10
Date: Thu, 24 Dec 2026 20:39:37 +0000
Message-ID: <607037.patch.ec2838c6c295@nixpkgs.nixlore.dev>
In-Reply-To: <607037@nixpkgs.nixlore.dev>
References: <607037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607037/commits/ec2838c6c2951bf2ae97f49f720c77c88fd5cb76
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celeste64/deps.json   | 15 +++++----------
 pkgs/by-name/ce/celeste64/package.nix |  9 +++++++--
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ce/celeste64/deps.json b/pkgs/by-name/ce/celeste64/deps.json
index 8084fc8820b0..8315d4396c46 100644
--- a/pkgs/by-name/ce/celeste64/deps.json
+++ b/pkgs/by-name/ce/celeste64/deps.json
@@ -2,31 +2,26 @@
   {
     "pname": "FosterFramework",
     "version": "0.1.18-alpha",
-    "sha256": "0jglck1ffdyp48sqmadlsxdddlyq45ydfzlxbrqdhszzi92ipq7a"
+    "hash": "sha256-6uAbRYr/a9hwXp1+13wh2NPWWte0qYo1Itc358Jk9Ek="
   },
   {
     "pname": "SharpGLTF.Core",
     "version": "1.0.0-alpha0031",
-    "sha256": "0ln78mkhbcxqvwnf944hbgg24vbsva2jpih6q3x82d3h7rl1pkh6"
+    "hash": "sha256-Bs4baD5wNIH6wAbGK4Xaem0i3luQkOQs37izBWdFx1I="
   },
   {
     "pname": "SharpGLTF.Runtime",
     "version": "1.0.0-alpha0031",
-    "sha256": "0lvb3asi3v0n718qf9y367km7qpkb9wci38y880nqvifpzllw0jg"
+    "hash": "sha256-TwJO6b8ubmwBQh6NyHha8+JT5zHDJ4dROBbsEbUaa1M="
   },
   {
     "pname": "Sledge.Formats",
     "version": "1.2.2",
-    "sha256": "1y0l66m9rym0p1y4ifjlmg3j9lsmhkvbh38frh40rpvf1axn2dyh"
+    "hash": "sha256-0Ddhuwpu3wwIzA4NuPaEVdMkx6tUukh8uKD6nKoxFPg="
   },
   {
     "pname": "Sledge.Formats.Map",
     "version": "1.1.5",
-    "sha256": "1bww60hv9xcyxpvkzz5q3ybafdxxkw6knhv97phvpkw84pd0jil6"
-  },
-  {
-    "pname": "System.Numerics.Vectors",
-    "version": "4.5.0",
-    "sha256": "1kzrj37yzawf1b19jq0253rcs8hsq1l2q8g69d7ipnhzb0h97m59"
+    "hash": "sha256-hkYJ2iWIz7vhPWlDOw2fvTenlh+4/D/37Z71tCEwnK8="
   }
 ]
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index fbb8d0849c61..e46693bb3717 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -33,9 +33,14 @@ buildDotnetModule rec {
     rev = "v${version}";
     hash = "sha256-XRAjDYIqYaQYCWNNT7UuLDKDBgq3vqxtCzay7pGICtA=";
   };
+  postPatch = ''
+    substituteInPlace Celeste64.csproj \
+      --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net10.0</'
+  '';
+
   projectFile = "Celeste64.csproj";
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
   nugetDeps = ./deps.json;
   strictDeps = true;
   executables = [ "Celeste64" ];
