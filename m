From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source2viewer-cli: 20.1 -> 21.1
Date: Tue, 15 Dec 2026 23:33:25 +0000
Message-ID: <602997.patch.ec29aa3a13cc@nixpkgs.nixlore.dev>
In-Reply-To: <602997@nixpkgs.nixlore.dev>
References: <602997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602997/commits/ec29aa3a13cc217f08aa0838fe3808d801b1d825
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 0e85d331d87515d84cfdc794082b0cb8d8c2ddfd)
---
 pkgs/by-name/so/source2viewer-cli/deps.json   | 139 +++++++++++++-----
 pkgs/by-name/so/source2viewer-cli/package.nix |   8 +-
 2 files changed, 106 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/deps.json b/pkgs/by-name/so/source2viewer-cli/deps.json
index eb0af4250d75..98c017e22632 100644
--- a/pkgs/by-name/so/source2viewer-cli/deps.json
+++ b/pkgs/by-name/so/source2viewer-cli/deps.json
@@ -16,82 +16,147 @@
   },
   {
     "pname": "KeyValues2",
-    "version": "0.8.0",
-    "hash": "sha256-aE0bZIn1mFlUVUYJBQf8VdlOTmbeaawLoLLjuxZE7G8="
+    "version": "2.0.0-rc2",
+    "hash": "sha256-neFNGm6VwV4Hq4YNgjgGJNnht5MuljJP6hoomdv5Pn8="
   },
   {
-    "pname": "SharpGLTF.Core",
-    "version": "1.0.6",
-    "hash": "sha256-aG6/X5cLoKRBxyvXl/4iX6kWAba7LuMgG86M4CsOVlA="
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.11.0",
+    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
   },
   {
-    "pname": "SharpGLTF.Runtime",
-    "version": "1.0.6",
-    "hash": "sha256-rcvhtFPFQUH1rVt1NW10PFRTJFGeAe5PQU6Mrtz1txg="
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "4.14.0",
+    "hash": "sha256-ne/zxH3GqoGB4OemnE8oJElG5mai+/67ASaKqwmL2BE="
   },
   {
-    "pname": "SharpGLTF.Toolkit",
-    "version": "1.0.6",
-    "hash": "sha256-cNoihUH9VjaNz2WTSJnO8s0jaPd+aIX3c6YkIDf7tnw="
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "4.14.0",
+    "hash": "sha256-5Mzj3XkYYLkwDWh17r1NEXSbXwwWYQPiOmkSMlgo1JY="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "2.0.3",
+    "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
+  },
+  {
+    "pname": "SharpGLTF.Core",
+    "version": "1.0.7",
+    "hash": "sha256-LB6kqipCmKWEdxS5HpTMxH+zYAylsn3QT/5mTnKzqBk="
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.151.1",
-    "hash": "sha256-LR/u8j8o5VhkythEn3tgq/XW2xqmHsB674N+ng6u5z4="
+    "version": "4.153.1",
+    "hash": "sha256-nPD6aBIj1JVr+9N5lcnqqNJZk1rj0ZX6xoH/mk6cSBY="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.151.1",
-    "hash": "sha256-8zqhEf9CQc+MsDeXEB3vwOWq3rHWuwCAd3iFQ/uLApo="
+    "version": "4.153.1",
+    "hash": "sha256-FnhXLdXRSIw/OYkkYL7BbCsJQkifOlFJq/vLrj2lNDE="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.151.1",
-    "hash": "sha256-nt58+/t4OynYqY99sjOxsQwDLJF88nD8Z+Wwj5DavdU="
+    "version": "4.153.1",
+    "hash": "sha256-2olnSU6xHYgUlND9JWKJMXTpIFbUHCLJB7KjbK8QMsk="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.151.1",
-    "hash": "sha256-pulHlVVEDtj9MO5zeEcBRFIYR66keeHv2IXzyAE/5Fg="
+    "version": "4.153.1",
+    "hash": "sha256-wnsEM40eTUAMIN5TQ1YxC5lx4SPggccyr5flb1Vy4a4="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+  },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "9.0.0",
+    "hash": "sha256-+6q5VMeoc5bm4WFsoV6nBXA9dV5pa/O4yW+gOdi8yac="
   },
   {
     "pname": "System.IO.Hashing",
     "version": "10.0.10",
     "hash": "sha256-TPzhNJAi0x/X5NoYu62MbRLB7GgVCneSqRDbV3aYQ0M="
   },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.5",
+    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
+  },
+  {
+    "pname": "System.Numerics.Tensors",
+    "version": "11.0.0",
+    "hash": "sha256-VOTXXIXBMemZd2SYU3F1DtozoN6b8C1svajtaktPJYI="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.4.0",
+    "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "9.0.0",
+    "hash": "sha256-avEWbcCh7XgpsSesnR3/SgxWi/6C5OxjR89Jf/SfRjQ="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.3",
+    "hash": "sha256-lnZMUqRO4RYRUeSO8HSJ9yBHqFHLVbmenwHWkIU20ak="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.0.0",
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "7.0.0",
+    "hash": "sha256-eCKTVwumD051ZEcoJcDVRGnIGAsEvKpfH3ydKluHxmo="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.4",
+    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
+  },
   {
     "pname": "TinyBCSharp",
     "version": "0.1.2",
     "hash": "sha256-iDoc6eebSXFYN2mzjdKI3yOlRsD3VMFS5MLx1RNE5UQ="
   },
-  {
-    "pname": "TinyEXR.NET",
-    "version": "1.1.0",
-    "hash": "sha256-QFkFY45RHhkIDJam9FbY7q79ZV2v+d0pvlbSt4vvJXc="
-  },
   {
     "pname": "ValveKeyValue",
-    "version": "0.70.0.499",
-    "hash": "sha256-HMMO3hXpCK7D+xXJ6RfA/sPPmjDubbZN4fWdv7kTBhg="
+    "version": "0.80.0.542",
+    "hash": "sha256-wVskhRYuRhUh/BCbWaq0xzEAAmRqfrwlGBqOCks6XK0="
   },
   {
     "pname": "ValvePak",
-    "version": "5.0.2.177",
-    "hash": "sha256-6wU1dGgTQiqU3iNjLewf/zCspf3yzTL6abt1eOhFc6w="
+    "version": "7.2.0.221",
+    "hash": "sha256-oJU5QchwsOitwYsHCY1gGQ8NQ4hFceM0indtuXtYKhQ="
   },
   {
     "pname": "Vortice.SPIRV",
-    "version": "1.0.5",
-    "hash": "sha256-CMq4YA1ZM5M5t9IKOS8CPM+/W8HGnjA93YiuIvuHRZA="
+    "version": "1.0.6",
+    "hash": "sha256-7Bw0Zhr9u1t/4ge9TE8lQU7tpSwqFleLpat4ECpCIec="
   },
   {
     "pname": "Vortice.SpirvCross",
-    "version": "1.5.4",
-    "hash": "sha256-T+tgMCiRm9wnbd4qkmjHip7jErEWOnXOju5A3EV8dGk="
-  },
-  {
-    "pname": "ZstdSharp.Port",
-    "version": "0.8.8",
-    "hash": "sha256-9nlxkt7r9FNfBgHCJz51DaDAIGLjCj5KPEARuawiQDo="
+    "version": "1.6.0",
+    "hash": "sha256-bCV9lxpHuunBO1Xg63px8UKDhmksBH9GnRhnfhsGorU="
   }
 ]
diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index 5009462b904b..dcf4e571fc5c 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -12,18 +12,18 @@ buildDotnetModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "source2viewer-cli";
-  version = "20.1";
+  version = "21.1";
 
   src = fetchFromGitHub {
     owner = "ValveResourceFormat";
     repo = "ValveResourceFormat";
     tag = finalAttrs.version;
-    hash = "sha256-CMcWWf06lBNLGvFbalEn+LsbeOV3NmUtneDa8tKrfhQ=";
+    hash = "sha256-f/G9tUovrX7LQ1SyIagjegt2z4EdGgGlzDteTTVciWs=";
   };
 
   projectFile = "CLI/CLI.csproj";
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
   nugetDeps = ./deps.json;
 
   executables = [ "Source2Viewer-CLI" ];
