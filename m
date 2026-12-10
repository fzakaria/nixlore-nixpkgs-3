From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet-sdk_10: 10.0.404 -> 10.0.405
Date: Thu, 10 Dec 2026 13:21:27 +0000
Message-ID: <600349.patch.12fecde2404c@nixpkgs.nixlore.dev>
In-Reply-To: <600349@nixpkgs.nixlore.dev>
References: <600349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600349/commits/12fecde2404cc6fa96bd8db141f71bc123b708de
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210132127.Ut-mNI8qwbE5a2mdW_M6teLvwgxh4g8DZUL_UVrmViQ@z>

---
 .../dotnet/10.0/4xx/release-info.json         |   6 +-
 .../compilers/dotnet/10.0/4xx/release.json    |  14 +-
 .../compilers/dotnet/10.0/bootstrap-sdk.nix   | 156 +++---
 .../compilers/dotnet/10.0/release-info.json   |   6 +-
 .../compilers/dotnet/10.0/release.json        |  14 +-
 .../compilers/dotnet/10.0/releases.nix        | 458 +++++++++---------
 .../compilers/dotnet/source/vmr.nix           |  12 -
 7 files changed, 327 insertions(+), 339 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
index 2dc697b3d30a..2f30b04e7ff9 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-5SUUW3ZLLwsZoauGhILMPmM0u/x8h4N8/gd6EGrVMiQ=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.402-servicing.26505.111.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-1RYa/lTt1Z01+hsQ67KWXJLJ/Bh/cO/wQxcKB9AxVk8="
+  "tarballHash": "sha256-1d+qAsG1WvbvW+XRnEZJnLdtu3IfuqnXZSfLRuBkD+k=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.404-servicing.26529.119.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-z9wTwTpGCinoSbMWYcagllQvIrIQp5yg3FgFs7j3nSA="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/4xx/release.json b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
index 3aec2eb5df1d..9f416c8256d9 100644
--- a/pkgs/development/compilers/dotnet/10.0/4xx/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/4xx/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.15",
+  "release": "10.0.16",
   "channel": "10.0",
-  "tag": "v10.0.404",
-  "sdkVersion": "10.0.404",
-  "runtimeVersion": "10.0.15",
-  "aspNetCoreVersion": "10.0.15",
+  "tag": "v10.0.405",
+  "sdkVersion": "10.0.405",
+  "runtimeVersion": "10.0.16",
+  "aspNetCoreVersion": "10.0.16",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "2ab2854867733112c84ac12c4273d7970ac3afdf",
-  "officialBuildId": "20261029.19"
+  "sourceVersion": "13555f31c663b9fca05fc48a172e8be68c334d5c",
+  "officialBuildId": "20261120.19"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
index fc5248c8810d..66daebebc85c 100644
--- a/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
@@ -11,8 +11,8 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "10.0.13";
-      hash = "sha512-0X3X3VG/W+UmO9EiS88KlEQ8wppRe0bctvc5b6qu8tFBxRFfg/NBwriNeR7LMYa0AzNachpvtmkXHE6WyI5zJg==";
+      version = "10.0.15";
+      hash = "sha512-q/cuZxi8XPwa4dpK+7y9t3KoL7T6qQZUtIqqN96YKx1Kcgr/bhD0K3U+OaLlrWVn6R23UrsEr8FARqKYVuE3Zg==";
     })
   ];
 
@@ -20,89 +20,89 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-+oFHDejFRowp86/LQ1YMNf3uRWc2v5IkRAe2za/khdJ4zAbc9LuvVAv+XRu++/Nziyvj4tFOB8KRPtMKXBl8IA==";
+        version = "10.0.15";
+        hash = "sha512-btXdn8lQ4CPmQjM8TQQMyTaSQlKLcfTPOVj0BsbJZFdbR34hconW1RWdXfKjfSafHIZHOv3IJo6yu9GEbYgS3A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm";
-        version = "10.0.13";
-        hash = "sha512-HFBUUKWc27tTuzFczdJdmZp6Xc46IDZpqCE6hxDuPckTuKaIFL6o7yIoif4RQlBVtrXR59KOsjBprq03Ebqr7g==";
+        version = "10.0.15";
+        hash = "sha512-71GIp1OhZGsYEOxil5gHVc89GFeFMdp14q5I4tyz9RDZYhsnW3+2xgKT4eMztIPRg1g4hCS68gMcg7aB6oU2pw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.13";
-        hash = "sha512-PJmSzSteyO+AZX3HiLl/O8A+/kMI43aKJKgcvEb5SIBMiyRfvqL2BbEITw215lnP4K+zlfg2KIyVCmeCvvwEKQ==";
+        version = "10.0.15";
+        hash = "sha512-pGY3FFHJINc/U5oyXwhAqEHanKJKmX4uZt/RfI+GYwnBb32nvTl4y5+wHdYAryv9WwgG5SEX3jcHNoMADxKA6g==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-EN4+Spucp/yPiEVTygA3FTTy9noYDxnUDDb9mQ6PB0BkSn5IN0lhINOPuqh5Zxj29NJU/59E1HEqLzbO4TFEvg==";
+        version = "10.0.15";
+        hash = "sha512-wdBX6mEaOy+d5ym+jb+vQdal7ZIL4DaAvlRdk4OzAvmMSEU742SH5849sNfkiRVhR92+l2bmNNpXKDhEKD8EiA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-xCcpVW3jRLfLScyeXIDiJSqpFI2r5+a8SEcjfaH8Htig1CH80Uk+h+0edGvPLaGEgwjJ/70mAuIhD+WXteH79Q==";
+        version = "10.0.15";
+        hash = "sha512-gkB3UfLLb/+9KAb1/YK56HRKoieFkj9MTZBTLn0GRVrCx5WkoogVSKfIpIoxOWf0LJ1QbgrT6GOv+jueFAPKhg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm";
-        version = "10.0.13";
-        hash = "sha512-uSJCZ9IKd1RD06U2hquvRYqKdfS7kSuo2ixG2eBh+YMbARlTMbzxSFghBHyV2Z97pxr0kNoKnXRhrwThFizbBA==";
+        version = "10.0.15";
+        hash = "sha512-8VwVwWa+faPCpEBUe2++2VpU7hnvhqMHizk/Wbgm2lE3O30BeYfAZAgQlykbDcoUiGQJxM3XfGjWY0ABI1GxIA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.13";
-        hash = "sha512-rwhA0w/J+5Gd6s0Jz7yddnBpyysiDTTRIeNga0g84vYk4WwENFTZDEVnWn1+hgx8yejRjm2/1cHIBBZYJZwuaQ==";
+        version = "10.0.15";
+        hash = "sha512-8hR4SAjnWa9sE9jzQ3aoana5K9PE+HTnY6zKc5a4nlZEzxfpCmrGSd2s6SN1LPwGjgqAufGB6MNltbQGGPWNAg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-z5EQqXnArBulOqhgGZ5OlTknvQbLyuXCXNFYDKI9nswtixz24WvG5KqOxkw59pwTYiZ4Q/7aYQnvFq2SDQMcaw==";
+        version = "10.0.15";
+        hash = "sha512-dCRuO3McIYAtevwTUa2sbCxAu0ckBHElMekY0gye4871a7/zySLD2lP2pUVHMvCSvT9WngI14uKWDkGwRQVsSQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-TIxscT7D3tTYA3oRAkjkLuOT6Peup8n6fRvi56RGkDVLVaOK6aREeNnMYva9uD/PxQsyTDvnmpIHZmM7yFr4gQ==";
+        version = "10.0.15";
+        hash = "sha512-hnYcF8i539at9SWnB9t1b0ENkIt3lMsao1o6rlTA6ng50/DPuRCdvV4cNuQ2JCCWfaG64wC6iSvQf/ZomP6d9g==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm";
-        version = "10.0.13";
-        hash = "sha512-99l5PJ1fQb2/a4fOVkfRIEr6/WhcqM0vDU+emtZcgJLjjbHsxAEJC3XsxPxj1MhPqzdxBL/DLxixRHI4KJX93g==";
+        version = "10.0.15";
+        hash = "sha512-7mYe/jAWuelV+Zb6SzLmI6Om4/d/dMcNKZP8CySkThZQ2pHkWs3qTcikeix1Vh2TtCeO+HNtdlsxQfBz9Pk95Q==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.13";
-        hash = "sha512-NgKcAogXwUfzDlCd9DZZP6tz42LuH1225L/FC+WfTfV9t1LydY6YChBnkuI3ighhZPhfi07ZtNqfbyp+fwZq0Q==";
+        version = "10.0.15";
+        hash = "sha512-w92PcUh2afAF0CWBHnPuLXPwmUvPLYZZmPhOuBOZcwHtqVeq81uM+qatlq/cs4LLRSuv6mkdwQZHmvaGMBc7Ow==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-yJ3xUvojbSbYV4H8r3e3COtAbOoawASogXeR3WLUJGc8GSEAeJagtuKrZy6aE9VqCupXU8Hqrb8hnK7gVzniZw==";
+        version = "10.0.15";
+        hash = "sha512-OZd0v8M+UrTCS9Ly2rz5uebluA12p+i52jmPzb8w9Wed9FnQKVBf3Pbv1PdxP4BbAffoD/PJhekRYa22rUX9Cg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-uTisbEjLVlrf4gAkvlA/mkJe7ISbhfasVMhMayPzOiw4Qv3doTPfPyn2JzfN0ZS7oKES1p8d7hVNmBzRtwu4gg==";
+        version = "10.0.15";
+        hash = "sha512-VHBXj6SxE5bcH6VHC2I5WNOzZdZlWgzf9MiTL4+Is+orxNN1IHuIn4oFOM2B6DMcebMkil7PKP9cR1sw6TQCCg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm";
-        version = "10.0.13";
-        hash = "sha512-LxXiBuMNJAaArwFxUEJwiLQBpsjsnNlX2i/eF0hED2wX8Fyjt9Dd9wGmJrhuPn5PBeQzmK0NI+PBg876P0eIuQ==";
+        version = "10.0.15";
+        hash = "sha512-LHuN+EQkhlLfEsdCHNDOqTv8gIfe4PeXH6ZYMclEPUfuQOEj0RyerZwB1DQjzGiSLTkmUUzsGZt0vcBfMUrVGQ==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm";
-        version = "10.0.13";
-        hash = "sha512-lS9+3bvleyjJ7hRbFy3tGt+PzOWrFuEjEE/tAF1uTievva/UIUeI/r6Bfqlrmw8UsRqa9osTtV+LODCJbWhM1w==";
+        version = "10.0.15";
+        hash = "sha512-1lrc2qTcj/F3Qaxcab7uIRCT2flEr1XyTJ/ctNB6vjwJVwOlC0Mc0h30srfpuR5OzFquKDYIZG5xsKal6a+RKw==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.13";
-        hash = "sha512-RetqimPTPg/yCy+h+qswPCjOB9xl65i5HBgpsrM8HdvKoK9LAB2ZCnk8fVlwCmMKC5fyjo/ZpD4D1H2nGg3JSA==";
+        version = "10.0.15";
+        hash = "sha512-BJzXfF/BPPqhLRyV7CAaIgLJKSSFT21Q1fTGf7KxvtzdN5Q4EOfWBSCVlSUoLEJthPiUje7fIjvUbwM6CZ0wBA==";
       })
     ];
   };
@@ -111,119 +111,119 @@ let
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-eVv6CPHngsyet0EQLuXxXa/R4OLyZfEd2M5eNPMO3lHuqaCmAneyrmuQLxOgcOf7cLEHgBichXeePqx6C75/4A==";
+        version = "10.0.15";
+        hash = "sha512-NnCT+hi3aWrNi03qZ2AY+QeemFz+HigO4qNYiAGuWslJZi5NsVXFplIgbBu6mttq7xLlFmglcJy08Kky0LSfPA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "10.0.13";
-        hash = "sha512-8UR0QzIs/ZA/5SkXoHZiCWJEQvrLQlJlnUJt4gCQx+KDT7cANolKPyX9gsH4E/+9TFdKJs/tfH37soRCwNL9GA==";
+        version = "10.0.15";
+        hash = "sha512-uyFmBiC5sVKn7/EIraL/ZL7/4jbEi6FBvfnZ5yh5hkBN4vd+72Dgggfl+wVOSdkCQWKj0Nq/MSRYNYZFTmtgng==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-0/onL7C/TK+A0kkCqMHWU7Ek9Y5xTgzL+Iu3f796T7tGSU+nCNELuAqvgf96Bz+eqE5hWZExam9QHQ1pQhBkIA==";
+        version = "10.0.15";
+        hash = "sha512-OY9hawrAFEnh1F0lbKMAcXRATMTPOoMDWwa2S23E0MPptyLgGcBVQeFEh3Xa2B3SMHlBDYpjKJAbokrJXamfow==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "10.0.13";
-        hash = "sha512-/REkglvNhkHTaYq+6/YVY2rjleCzgNhgJ2/7bEvpy+38SyktZh19QmNm0261frVAGv2OWM5CtxO9rK1R6JYx8g==";
+        version = "10.0.15";
+        hash = "sha512-Ak6y3EEqwNT/ZL5WEAoGbjxju8MisXpnRxYRynRifotaKEadhhWk5/z2KTvNbnRyAvMqrbN21TSnJY4NxZShxQ==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-/EFfOaa0F1geXvwzCXiNvGaV6mqdNL7H2sJ6vLQ2mkMxplZKyRXdxRQ+L2CSw5JQPQF1Q+U8IEpM0kLTeTbL8A==";
+        version = "10.0.15";
+        hash = "sha512-fPJFHROvWAFOVqvFF9f2+JBasV8RcuRvu9hDZIz2Nm/mnkjbnfNSMnpDy2XZurjuN/fiiC64spsB4P7NWe9T9g==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "10.0.13";
-        hash = "sha512-t1bre8Gyn+Lp1OEm/5dEr3VZGscoFOlY3vWxVfs7OuqLQKKrCYue8Z/hxEPvSEO1u6aI/BObW92rbbC0ajKUqQ==";
+        version = "10.0.15";
+        hash = "sha512-UDRfvR+u0bf/7cn/gbFxOG+2Py6pAGXHBK4p//mrEGJopfTQ6cohTPL7LCcXdyaaOSMw0ggYfUwKh5EyjzTQmg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-Jo4hEcZA/rdEl6NVO5iQDIiujr5Lhai/2SSgOIIsx0CnyCz+rjY3D3S6YlGR1AVbk9x/yLhBXRiPlyXz9n0y2g==";
+        version = "10.0.15";
+        hash = "sha512-Ug0Q36zsJiyFQCJFjWe/niTz5HCR8KQOmU98HmhlAZjy8Tp/bT5H04MZzXdNz5TbvlSEqiJCOZ5lT9SUj8vykw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "10.0.13";
-        hash = "sha512-FnYzH7x7GcAjBpNDzxabDPO8Vx3BvCSlcgusHolPhOKtHdoL787gCM8UHsEtE+ZW7/dPAAzLG2e4vQ2oJtyBRw==";
+        version = "10.0.15";
+        hash = "sha512-9C7IqzWTJkodw5bK4G+3XGCkwDeaTkG/sB5eNoFeOE5CdUDr40M+wykO5JcMr6iHaX1ilVoHxj6u6bRJAL7jTQ==";
       })
     ];
   };
 
 in
 rec {
-  release_10_0 = "10.0.13";
+  release_10_0 = "10.0.15";
 
   aspnetcore_10_0 = buildAspNetCore {
-    version = "10.0.13";
+    version = "10.0.15";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-arm64.tar.gz";
-        hash = "sha512-f3C/EvcdCUk3C11mga2XAtE/Xx5Hb57I8EVcVkqbaeT8pFXT0gGu+FAP738kRVsnh3IVIjPVo2odt96a+tTtNw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-arm64.tar.gz";
+        hash = "sha512-HYKmgihxwOdQ0tPTubJ2V9JKIIPrmZwveLObDNEIYheMssbSH5QVec1SG69XOKeNM3jldUxYlak9dUYTXrQOxg==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-linux-x64.tar.gz";
-        hash = "sha512-eyDUFk8Jfhz2FtgXS2pkvhAObzDcTgKLFuVR6LDIbf8O9CS7S/UtH/DsyjjhAtP6gIFOBsuFoy1u7kw7mXZPeQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-x64.tar.gz";
+        hash = "sha512-cEdRxtZxtyCTWhiEno8QzbaThUnpzyVJMFDryDipXrXLHKqZNtLtrjuFxZdXeO2SbptzbjolgthhQRurujIpww==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-arm64.tar.gz";
-        hash = "sha512-sd2/bERBz0k4AWuDZgZfE5lVHUOgsS5+ay1FNVqVUPTzn2lEzduuPo1pigYhOx+FufjiJNnaqOr1GiBIoGLecg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-osx-arm64.tar.gz";
+        hash = "sha512-aLjSAb4S49j4vZ47D1m1AJf7Og01svWZomm7Ju111bfDwArs0PxZebwiRVlVC2lKvgR9T5Ysy1i1DphfB+39cg==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.13/aspnetcore-runtime-10.0.13-osx-x64.tar.gz";
-        hash = "sha512-JB5O4LGnLrAyD1B+lJO9Zv4TMc1XHfz6si2T2KIa5n9SPIgGoXeo3wW0xe4q7eN+JdodwBv/xYKxQ8CLQJ0KYw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-osx-x64.tar.gz";
+        hash = "sha512-WYGj/kMoWwJ3RY27M+xsPNtWH23jfvfMLRWjtcLWCGJYhxJMx/MbrkEqN7PMRD/odnFtgJ84mD+RJNK14zTHww==";
       };
     };
   };
 
   runtime_10_0 = buildNetRuntime {
-    version = "10.0.13";
+    version = "10.0.15";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-arm64.tar.gz";
-        hash = "sha512-+fCwjn11/5UoMpJQv/5YQYqcHWokZ7x7wZZZt7OF1nxWbbhHfYDqTAh7St6yzAW1HjPsR62Xe5fx7tfNQzvoyA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-arm64.tar.gz";
+        hash = "sha512-4ui5B9nrbCOczPXB/mf9mnLFb93M7cqbpByKU/8DQpOzNf3Z96tQTwm/ez8WXg0U40/J6h8GzA6G0N+wbSdLag==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-linux-x64.tar.gz";
-        hash = "sha512-lXTZU2QRBAlBZzXnhCeW+NYUwh10yyXSBKPkz9EbLAXv3xnKibgGllCgT2St0nBZZ9ywS4Zlo216PzCl2MBa/g==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-x64.tar.gz";
+        hash = "sha512-qQF311vIkfcaqBTd47z3ajVvWlBoJGafGJF1RFeVSj0Tty88oEyY+g/liFFKWngfioexeTDugCEFwU+e2ygxig==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-arm64.tar.gz";
-        hash = "sha512-M5xbAxtf19ZO3ScxSh0PihMguMYfmsMFwdTNthyUvEOEgoZ87qCdOPxxlNoqBeaoaxZJkqXseT6j1lzM4OprrA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-osx-arm64.tar.gz";
+        hash = "sha512-GFwmTZ5F8U2owLK0miTTp66kcZmag67teivxZEMCkqq8FdnCLS60SyZXak4zHKD2tWSAXrL2WI1aKQ8Ca4bM4A==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.13/dotnet-runtime-10.0.13-osx-x64.tar.gz";
-        hash = "sha512-dzz1tjVlxKA0H7VFfzR8ZEAc3HPtE840+ILJlPyMKjEcVumfdkPx0EiQ9KyK4sRSTmBz/VQmDi0+JTjtfJUddA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-osx-x64.tar.gz";
+        hash = "sha512-ErAh39pnKKsiK751m5ubbsVf82bucwmiHuYtOFya1RYRimsRgFgrByz9YINealiNbVnG2kWsn9qq/++LZYwpKg==";
       };
     };
   };
 
   sdk_10_0_1xx = buildNetSdk {
-    version = "10.0.113";
+    version = "10.0.115";
     srcs = {
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-arm64.tar.gz";
-        hash = "sha512-UTFBQwNFnZdSvvAiyJ7GgbcFluVEVu4cePGKUvuSM/vz/bGLV9AT0THxIfxkPY9H59oBSFJflamCqbdKxYqQEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-arm64.tar.gz";
+        hash = "sha512-PS/GGjkT47pl8cYYjwoZPFjrIZwx/dGaDQerL07GY/w8UzjtM4KUG6xF9mbGybWNkIKnRkIjJE48pLGCldFkoA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-linux-x64.tar.gz";
-        hash = "sha512-HydG02hO94LEMI4FbnCek2GALgguQBr/N2CGgSUAmoruKAP/PuuHWH3GDHZuXcT5v9YFHGYKhWAsyJLDH3IlbQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-x64.tar.gz";
+        hash = "sha512-Ab8EjPBJWnzna+B7liPThcnZ8XIjfQJn3tJcMfSxlgTXTx0yjQ7l/mvPsjyyDEH7ByybhPzmWCwg7bHj2T6gEg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-arm64.tar.gz";
-        hash = "sha512-H+foO0cDfhdWEVBPCyOKGNlVieFBOiLqRN5D2KW//Cg7mq29WyxN487yQ6xdAWfyx10i5ecZ7OpLnghwfKEFCg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-osx-arm64.tar.gz";
+        hash = "sha512-om4EkynKLgkSiCu10tI0K3jeibQDA99Gokl3R0WiZanv8F5PNOaGmitht8j8YoLpPQBtEE9pQz4gjcjHyXkeHQ==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.113/dotnet-sdk-10.0.113-osx-x64.tar.gz";
-        hash = "sha512-zA0pqFGBhsowA+/pocyb7evJxU3sUVc88go/vpaUvfOEyYZciqBB8qpGkcDr9DHLOHh5bojs0X57v7RrPNI7hQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-osx-x64.tar.gz";
+        hash = "sha512-GTWqAqUrFgRZbAo2OB3IdzMIb8ilk1dI0QvH/lg8k66joW64BubVRFPq4gLIKybO7CxbOcTHGmdN3aDRI0OYxA==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/10.0/release-info.json b/pkgs/development/compilers/dotnet/10.0/release-info.json
index bbb1bbc2327f..8e9298f49e39 100644
--- a/pkgs/development/compilers/dotnet/10.0/release-info.json
+++ b/pkgs/development/compilers/dotnet/10.0/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-4+Ts5jpAx+fGfr927DQsTvcGv0Ox1bnjINNRR4JDm+k=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.113-servicing.26504.104.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-hYMX6gJKl6cUWeyJH8HRX7+RrRtD2a2uA016nzsZQ/U="
+  "tarballHash": "sha256-vKOwgfoyNhn5pWfh9BUud1w3DS8yBKQ4RuPudeOdWRA=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.115-servicing.26529.108.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-6g6tQhurlEanq7EBurI5L7hwXhMaA5QAxefNqqmIPk8="
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/release.json b/pkgs/development/compilers/dotnet/10.0/release.json
index 8603136465f2..3747e584abca 100644
--- a/pkgs/development/compilers/dotnet/10.0/release.json
+++ b/pkgs/development/compilers/dotnet/10.0/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.15",
+  "release": "10.0.16",
   "channel": "10.0",
-  "tag": "v10.0.115",
-  "sdkVersion": "10.0.115",
-  "runtimeVersion": "10.0.15",
-  "aspNetCoreVersion": "10.0.15",
+  "tag": "v10.0.116",
+  "sdkVersion": "10.0.116",
+  "runtimeVersion": "10.0.16",
+  "aspNetCoreVersion": "10.0.16",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "8e0f8ed2312954727f8919d7d1c2f78b483b4ee7",
-  "officialBuildId": "20261029.8"
+  "sourceVersion": "70751fcf866e05a69b085a8d9e233b5da81aef80",
+  "officialBuildId": "20261119.10"
 }
diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
index 3a0400a10d22..76111eb481d3 100644
--- a/pkgs/development/compilers/dotnet/10.0/releases.nix
+++ b/pkgs/development/compilers/dotnet/10.0/releases.nix
@@ -11,33 +11,33 @@ let
   commonPackages = [
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Ref";
-      version = "10.0.15";
-      hash = "sha512-scmS5owAPL7EYn5egcNtAU4AbuMFmOCkpf26W9m2GRgosPd6bL1KurB4jRADbfc0jOeBjuII6oxK3/EnOUBstA==";
+      version = "10.0.16";
+      hash = "sha512-rmDeWxsb2OQX0CIfeXL5cOalx/+F/PoqXWYSSabTw2vxu7vyjNtykv8HG/hijUUnfBGsGN3DZTx3MJ3Xbd92UQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.AspNetCore.App.Internal.Assets";
-      version = "10.0.15";
-      hash = "sha512-X7I3C9SAfrviW4mNWZ1zJMXpyYGZ5e4SS5mr8JdksZqgxO2ns7pDNoUoAXFQq+hBYIIw/SB3LJuJunUHPl3/Kw==";
+      version = "10.0.16";
+      hash = "sha512-ZYvfLCnjD8o1bPnQYMkDh7WjZjwVMGUOIy19740OP3fev/fE5FCyHm0ZWVpvIU8YvNdcTtRvX+KVJpxOvRry0Q==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.DotNetAppHost";
-      version = "10.0.15";
-      hash = "sha512-k50wtKJTncqvk8CT5+oL7iWg3/dGXEUQareA7vSNJ3662kdLlUXdyW1Z+PvFAERYPIzrV+iD9GKag3Rz0hg00Q==";
+      version = "10.0.16";
+      hash = "sha512-qKo0wKfJfdVAs1OameU3OldgpD0hIKxjDZMJaoG7g7CBe3McTvHR5CvrIW/UR4b6ZwPvQBfK8UH/9EMXxlbyXQ==";
     })
     (fetchNupkg {
       pname = "Microsoft.NETCore.App.Ref";
-      version = "10.0.15";
-      hash = "sha512-fS+R/OlE7AEqsnQ5FzHYUAR5dw4l3jF4eXpmk8dCCas0BFRd4LNlpzZ4BYcLoOOY3IM7JuEoF/1gwdgr8rfF8Q==";
+      version = "10.0.16";
+      hash = "sha512-gVSGLyRMhdayfRvriGy6DGbdVdc3Bq9wMxCfPglAB61BrU37o6bMCOU1W7BE2Dx+waK9oQ/GLXG9fTx/WtK1YA==";
     })
     (fetchNupkg {
       pname = "Microsoft.DotNet.ILCompiler";
-      version = "10.0.15";
-      hash = "sha512-cZNLf6PwbHrXOabWzdqJ53E/kuDNoaB0V/VP6tk79KBPRH93QRMsCPJMP18qb71VW2PvbQWIIHAJkIdfSbn9ig==";
+      version = "10.0.16";
+      hash = "sha512-9IOis59P2OpV3aM+Yb2OI0nCQyKpftpaTWrQ26ycZlOoQ7meLGBka4sSYCVvkWo79arW4mH1kYF5H8706Qsgig==";
     })
     (fetchNupkg {
       pname = "Microsoft.NET.ILLink.Tasks";
-      version = "10.0.15";
-      hash = "sha512-q/cuZxi8XPwa4dpK+7y9t3KoL7T6qQZUtIqqN96YKx1Kcgr/bhD0K3U+OaLlrWVn6R23UrsEr8FARqKYVuE3Zg==";
+      version = "10.0.16";
+      hash = "sha512-sgI8rcPxXLAOOISqIU+dkepnoIcblXM8JztjDEeXauzBYU5Ca3oKxPOezZqad/QmGrjFhS5DC42rNiasjOB8qg==";
     })
   ];
 
@@ -45,118 +45,118 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm";
-        version = "10.0.15";
-        hash = "sha512-P5eDJA2SAVcYOAUbUrBxBRf5RLPFYOkP+gTch/Tq6U74V/leCJo3Ct+KdLjwFNMmbuOUpGLtLMrtEIYzUn+zyA==";
+        version = "10.0.16";
+        hash = "sha512-PZ8/cdHNz/n1V9QV9rhnelY4sEEgPFP6wD9SaOefd9e4nyekGMtrj+kA+qbGNsR97ZLrRw4Ovw8frrunpayN+Q==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64";
-        version = "10.0.15";
-        hash = "sha512-btXdn8lQ4CPmQjM8TQQMyTaSQlKLcfTPOVj0BsbJZFdbR34hconW1RWdXfKjfSafHIZHOv3IJo6yu9GEbYgS3A==";
+        version = "10.0.16";
+        hash = "sha512-YpajRvU9UXiUMq8Vtf8s+6Z913uHVgR5q7Ngm+q2M5gyhd8ySOFWWlDzUzvz0uztbF9ZpEgjbB2vXqEFl0QF1A==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-wdBX6mEaOy+d5ym+jb+vQdal7ZIL4DaAvlRdk4OzAvmMSEU742SH5849sNfkiRVhR92+l2bmNNpXKDhEKD8EiA==";
+        version = "10.0.16";
+        hash = "sha512-UbgI8auBnUFT0ZLl533W4uEp7Tj+qbq8jjTbm7u67mLJ8IpgMd5UYr09XU3BXmpDPH+pPbUsRmu/2oY93/l3oA==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-x64";
-        version = "10.0.15";
-        hash = "sha512-gkB3UfLLb/+9KAb1/YK56HRKoieFkj9MTZBTLn0GRVrCx5WkoogVSKfIpIoxOWf0LJ1QbgrT6GOv+jueFAPKhg==";
+        version = "10.0.16";
+        hash = "sha512-zVP/IjjfRnrUylBPPpIPqXr72/+mT9iy84luNpSaa14PI91p3m2foFp8RRmaXOBXtYEkfX6eBi1c6CEHDJPoqg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-dCRuO3McIYAtevwTUa2sbCxAu0ckBHElMekY0gye4871a7/zySLD2lP2pUVHMvCSvT9WngI14uKWDkGwRQVsSQ==";
+        version = "10.0.16";
+        hash = "sha512-gD7tR3X+QhcfeNQGfjtTrhb/qZlTu1hjABn8A6DW0L8QMEcaH+GK0/1o0kxvN2V6ZFUEaZZTfTVm+V9FXtc4SQ==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm";
-        version = "10.0.15";
-        hash = "sha512-jB2LHwuNvDCwr3EeficLj5VJdCN437LCWGE1vmsdZ6XlNQW9nK6JArLM3i48KyfKGXSXMnSaRAIAinOthBBN2g==";
+        version = "10.0.16";
+        hash = "sha512-dAiTv77MIZfWyInFOQADeCzsA+n7dQ2qT3WkNQZya9alLdQRg6uhVA6jpFINR0kPTFasiDx8NwYu/pd7pz8H1Q==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64";
-        version = "10.0.15";
-        hash = "sha512-7qTby3WNTpVspUpR/h9TpAsPTOpIz+xfPsrNszInOmhvwtUTJV0RtyR8v+mfc9/ah5ZRESCJtr6rwzD8n5/2KA==";
+        version = "10.0.16";
+        hash = "sha512-nwRlClMcvijJThhGOM61BQjAGFudCxEXeFwhJbw7jDg5woOCLDwzsIWbsgOvuD23mS4CbOIjqfG7j3u8QxTFJw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-pceZPmZqoJyHaz3FDN5FWeKwVC3A4zB8w+1YAjSjIvz96kuDIGTJp+xjd7PJ8Qptu+mMNAZyAGWO7V3iQPP5Xw==";
+        version = "10.0.16";
+        hash = "sha512-kMC7O8kuOXuPp1nPnPHj7n9gUuX2H4Hgno64KmXktQ+5y6T2qiq8D+eudg9bl9pjGDVVZNDDp6ILowEGiPaciw==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64";
-        version = "10.0.15";
-        hash = "sha512-7NimvNw756immyifxM9KNQI+gUnDEyFIhnWTW99l+ZuoHHWcoFqXKj63xekxenQijsjg35L5Lm/sjkW6/p68LA==";
+        version = "10.0.16";
+        hash = "sha512-Y1Vj/1AVx/kfj/YNZ8w/TWYorb1WnNNuZwppJS8lmslO52atoEN2z6WcJwH6Uhv4lE2hoeNculAevASpWmh6/Q==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-a8qwN8/SAElQAJeMTnwaVHtw2ECseopAKZEpdxJ+KiEa0WDHOmFRQJw6OwSXMRnqn5q2jL+bp8JgZDdofuDiCQ==";
+        version = "10.0.16";
+        hash = "sha512-Vla0YQ3Bv8/akEUHd6CsbghPkYOIem16R3pNcw9g8Pktffit9cYDSAzsgmaGq2E412tQ63IAqq67Lgd22F5tCA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64";
-        version = "10.0.15";
-        hash = "sha512-hnYcF8i539at9SWnB9t1b0ENkIt3lMsao1o6rlTA6ng50/DPuRCdvV4cNuQ2JCCWfaG64wC6iSvQf/ZomP6d9g==";
+        version = "10.0.16";
+        hash = "sha512-Fk1dz3VgUn2zGK0ndvksVPcA6mxVcSt6NgZW+ktVhGzHNCRXVTCwqiC/t7u1O5MyRmWxszjlLYxVGfTGZYrqTA==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-OZd0v8M+UrTCS9Ly2rz5uebluA12p+i52jmPzb8w9Wed9FnQKVBf3Pbv1PdxP4BbAffoD/PJhekRYa22rUX9Cg==";
+        version = "10.0.16";
+        hash = "sha512-ypxnby5BpYWHj2CKBIwxRE+7kVzRJ8h05Tu45wqDbvK5KeeY8vRiHpl2vgBYldG4lvLw39WHaQxqutx0P4ZFhg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.osx-x64";
-        version = "10.0.15";
-        hash = "sha512-VHBXj6SxE5bcH6VHC2I5WNOzZdZlWgzf9MiTL4+Is+orxNN1IHuIn4oFOM2B6DMcebMkil7PKP9cR1sw6TQCCg==";
+        version = "10.0.16";
+        hash = "sha512-xZRxqOCjoT/i1nrGSzfxT3IlRN21fWoUurZt1GeIIy3U5zn9PQFkaAKewvwjhZiTzGXIVgIg7VP168OaHkEC7A==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-BJzXfF/BPPqhLRyV7CAaIgLJKSSFT21Q1fTGf7KxvtzdN5Q4EOfWBSCVlSUoLEJthPiUje7fIjvUbwM6CZ0wBA==";
+        version = "10.0.16";
+        hash = "sha512-uDQt7eyrYFGlO5TGF0uDCU4YRFX0AEhpT6Tt4q0Tii26Fsq5vSm9h1CBFkUvfdbEnxSqqt8qVkZfqnxd9MbcIg==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-arm64";
-        version = "10.0.15";
-        hash = "sha512-6AqVp5hOHLYjCjGLHU7n0yLNDFfU3801/s6O0mWXgvNa4NLRv/DwHgFlDdS8zls6sAyhDfssj+uSaFmuBm53tg==";
+        version = "10.0.16";
+        hash = "sha512-HSVC5q3hFLixO43pnx+AQAIoTU6FqmCuU8HQq2Wbtq2BRQKM/2ZDJtnCnnE0Baib9QOi7NDCYQZ8su2mplNd0w==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-LGkfSHnrQ31v096XFtd5DIO9aTzHabZYhoSmPdnH6XZsnvXmklYkMKIXFtmicqLpI7jFKCXd6kMEfxlVGDhmSQ==";
+        version = "10.0.16";
+        hash = "sha512-qXsOWuSApTcVmk+ujj+rXYjeiODEF6k5okY3SQagOziVQ46/b/9rvAHRV0bSTwpyZsUMb3uCMt65mIjELUwwEQ==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x64";
-        version = "10.0.15";
-        hash = "sha512-J3llcLiMPAo2OLdbxfPOgC3KZQcpgZ+xmdz+fKLQIfyaqQVNWP9bJ6xhR9JOybv2OzaA5Ep+WRI29/dq5+3k+Q==";
+        version = "10.0.16";
+        hash = "sha512-lSAh1rkG7XCdkigguuPSoJ1T9TBAaesgut9g1nWAGL3uA9VxnFCgxDyoMkmyqExsx+I/nDyIptMTpTun6FkFWA==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler";
-        version = "10.0.15";
-        hash = "sha512-4Nhb9uYM+qubw5jwNFEwnYhKUMJ5cw2Oy8boxpQqTU2JJXz95yM+eQ5Qrc32MGKjW60fb4s/72ATiBay8Ts4FQ==";
+        version = "10.0.16";
+        hash = "sha512-RY/nfkRjl1XrYQqd8yBH+UsQTHWFlOiZjcELwGRJIsHDV7wo9kYa2Vz4inLsNopHCK+QoHtCLNAQ2lm+RCGsxw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Crossgen2.win-x86";
-        version = "10.0.15";
-        hash = "sha512-fAS+Dc3oVZcSZLdRAuoQ4aBQ2JSQMBp8teuaRa6IdhsK5WYLgO0gdSf8JhY1ETigTICd2FzjTugIwE0eSToGTg==";
+        version = "10.0.16";
+        hash = "sha512-msr3BjjVJWKAf2kBxh5CbIbu16JwYGBw8O2N20T97mpi+wHe25c7JjF6P1z7Xndi89fheH6vd6m7GdGsaPG0DA==";
       })
     ];
   };
@@ -165,416 +165,416 @@ let
     linux-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm";
-        version = "10.0.15";
-        hash = "sha512-wujrtKDQSZr6NIR3ZSfQsiD+YhxPGyqcGW3NjsWvFGdk1DRqz4E3C1KUjNCKrm3PT6ACpr9hBNtTzLzXn9j1BQ==";
+        version = "10.0.16";
+        hash = "sha512-Pint6spnbbhBrycGAJhxNLE3VSFaceu+YOIT8kB0xDr0jhiJx0bdt1ki55eBDE+vzhoktZZ9KQPG31SE7rAEjA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm";
-        version = "10.0.15";
-        hash = "sha512-ZlNDi2WJ/KScjIrST91R7lZrfLJ/lanjz5LCFBooyZhq8B4ZLqBq0WpFTWrKDzuXzQ5LFsQ+agH/O9S4IsdNdA==";
+        version = "10.0.16";
+        hash = "sha512-H1ypHoIIfBfH+Ugk/JsjcXbd7nMQV/7mJ6cSJS+LFZpIQw3kW/w56aKwAIyXOlHCNNXdEmcd4iQlPxGNzxPsFQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm";
-        version = "10.0.15";
-        hash = "sha512-Gmzy3WsfnIKj7X6QiTIK3W5MXAmK9/sTJ+dut9J8Qp88YCaT5MU4/VwS2woUSbqkV4X3lUdRRLzL80jrAxyC+w==";
+        version = "10.0.16";
+        hash = "sha512-43tzfRN8SDfnZJDjwjOFg60c0GFikUv3t/MZ6BskyvavyQG94tdsEBor97aKTW7LziHVYRljrBcrf2SjRk2dRw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-cmNIUcsHuvIX63TkXuBDnDgwIVNUuxaE8v36NMza+3BHDLIcyv9OF7x3W6g5IjtUQvsP+Bsji+/oTJZBT7CM2A==";
+        version = "10.0.16";
+        hash = "sha512-P12edCdRxGeOCqvp7v8jU7+099Ec/m5QrH0Q1Sb+DqKVT0sPIzlyjyW6HUdx9o78erLR2jkNOWrZf8wJUh8MUg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm";
-        version = "10.0.15";
-        hash = "sha512-ZnvLOchqzU8Gx8t9WNuMETjapK0ZN2/6S3y6saGQNRPDvbhszoUIZfKbo/DdHd2SqH2G1N4Y9VxZ2RD9Bla/zg==";
+        version = "10.0.16";
+        hash = "sha512-S8KzfPgCqiLTyiM6LWxPRw0ijk+NCl1bTNW/WrD1S3mnvPdS0Dyzb/zYntzSZ1wSVKiumsGusKOi78Elt0YXoQ==";
       })
     ];
     linux-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
-        version = "10.0.15";
-        hash = "sha512-NnCT+hi3aWrNi03qZ2AY+QeemFz+HigO4qNYiAGuWslJZi5NsVXFplIgbBu6mttq7xLlFmglcJy08Kky0LSfPA==";
+        version = "10.0.16";
+        hash = "sha512-sZ7AXd8Mmqe2jd1TYJRrV7EwCkfJc9ZUSEb0cDhoPjOB0uUYp+WDwk2WcmuXRECdqLCCcOYTaCyDtPLQ0M2kHQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-arm64";
-        version = "10.0.15";
-        hash = "sha512-NdFrCsJT3SoSvAafvCKq624GY+0ZeEbJUUANETisZt2LNzp4UNhkr2fJSleKq42JN2ZGT76A4p7Da7T7BbmLpg==";
+        version = "10.0.16";
+        hash = "sha512-0NGDIEI+AAHlKlw244p1nUcI6rWLaFbglVZ9qqcKxv8i4Glbzx9ZtombY0l5QOdjk62Kc9F8ZEkGCv55grjcQw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-arm64";
-        version = "10.0.15";
-        hash = "sha512-uyFmBiC5sVKn7/EIraL/ZL7/4jbEi6FBvfnZ5yh5hkBN4vd+72Dgggfl+wVOSdkCQWKj0Nq/MSRYNYZFTmtgng==";
+        version = "10.0.16";
+        hash = "sha512-cgiZx57xAHt/kON/o+oMkTA3EmaOM2YUSFaE4ON8TSLtZSjgUPhj6WOHYxDVyICwWNv6e+4Og5rnqwvn8HJi+w==";
       })
       (fetchNupkg {
         pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-NpSjpYw9M+UjcI0k4PmwBIST9gqPhx98QiR1xRksEYhX8kyWwmnrPD0OphsAky+sRZdn19LseeQt3hVw4naxQQ==";
+        version = "10.0.16";
+        hash = "sha512-vycjz267Mrv9huFS3B0+FNkpVEDJdL4j6Q25kFc47d2sWdD2pBI13v1VxYGmRC611ROH8OHsocpdrcYLQtHhyg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-arm64";
-        version = "10.0.15";
-        hash = "sha512-p/B5tbzIAEcVJObO0AT6eAJcHbFSznh6JNrvraHoz4R09EGu1ZtXcRQ+CWynYyBCBDv4cwKKDlgukhSjkTlUEw==";
+        version = "10.0.16";
+        hash = "sha512-Y2LJhFoh2mdRW8uKe/1oZtdISZpG30rrT6+l6QBizOhCBuZRpS0iX1sx/Pyz6MA5CRoMymqWFgiNeI3LVa6bRg==";
       })
     ];
     linux-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-        version = "10.0.15";
-        hash = "sha512-OY9hawrAFEnh1F0lbKMAcXRATMTPOoMDWwa2S23E0MPptyLgGcBVQeFEh3Xa2B3SMHlBDYpjKJAbokrJXamfow==";
+        version = "10.0.16";
+        hash = "sha512-aYQgRmlPtWX4uyYzhEqVrPHYAg7qTAMphefrRtfB87cC2SekykSh4LY/gqiXHi/yUSkzFiKUxbgzcTR6m8OUXA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-x64";
-        version = "10.0.15";
-        hash = "sha512-u2aoKAq4ibayYLDoa48qERtNo6bQZxVNr+DCj9PSa25nsXBVzbNxnyRbQWcZrdAGXe9j849vTxhqBlKhrzUrTA==";
+        version = "10.0.16";
+        hash = "sha512-EvWqpeBho5XLXDrTkxNO4T1op5wJi/cYjbPAKzVOlmAajPOzBMfHOFjyH2dk30FmqO1axFeUmLWhRe6mSY+2wg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-x64";
-        version = "10.0.15";
-        hash = "sha512-Ak6y3EEqwNT/ZL5WEAoGbjxju8MisXpnRxYRynRifotaKEadhhWk5/z2KTvNbnRyAvMqrbN21TSnJY4NxZShxQ==";
+        version = "10.0.16";
+        hash = "sha512-tFgexTt0OITzUFtP2Ay4s6AMxQ5BU25M4p7iP5ZVd3ePo7qRx5IbOCSFeWKh37iQaWslmVBAG/+xYOp9eqfRMA==";
       })
       (fetchNupkg {
         pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-anqQh9ckfgYD5J6MwL0AnjG3jtdYTCtedjK3q1AcnpK7PconVt0S8Eeqg2YP8YLkHW43VLhAZ0wrU2PFDk+Kkw==";
+        version = "10.0.16";
+        hash = "sha512-g1wZ+6MDdjBYOUjFP7Ksbbe3OBhTUHvr+h2/eNBNJ1uRZDjvYfy1gUeSPqZoNoCiyZU+XUlQAB48IIh7Y4TM6Q==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-x64";
-        version = "10.0.15";
-        hash = "sha512-mI/C1nlTcTtrU47p+DDgJv4GexQSL5o2bbh4xqEEIR3BibzKn8ILZSI2rl377iXBx8tQVEVhNQGY/b+iwsuX0Q==";
+        version = "10.0.16";
+        hash = "sha512-s1fknZyYUxLC5sh4GWzs+FeBEPz8vikI4qyw6hBPdKAGuzTDzl06ctF6TGAwuzqvARi9B6RU5EKGlzNE1EdPwA==";
       })
     ];
     linux-musl-arm = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm";
-        version = "10.0.15";
-        hash = "sha512-BQfAouXzrfEWfpqG24dHDdEFqjbWBAuAzjXWg+6NoRl+gxNmvAGo5ds9XwhMZfoA3Kb0kU4mzBudQCUVzFXv9A==";
+        version = "10.0.16";
+        hash = "sha512-uJnRsJCLWk1/mwDGu9mN9JwUQmRxRtP94+hcBBiFYkP46qarBLGob9OlLyA0emjJbcQ6V1fT0Z1/mKyxzwpFGw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm";
-        version = "10.0.15";
-        hash = "sha512-tmgxgee7kbb6ERE08Ig4BKt8hwPvag0GDeYezj4l8a1R73QKXtQg3LLwThbdiiUpYZn9GfUoywWGmqrcuIB6Vg==";
+        version = "10.0.16";
+        hash = "sha512-PSqtCLSnSZDCyRyHogvjBC+zVtGfOsuFDaY7lRNSJE1TnqAKno3S+vj0wpBThUU/mhVMQ434vQ6Xm/PxcEjCpA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm";
-        version = "10.0.15";
-        hash = "sha512-HQwM/fsH3IfhF88JAf61wKl4VD6CO8E/rRYpSY22JN0w6jCwaFFYBIkwnZfoEtKPBYjAoaWqkn/yo6eT69s8Lw==";
+        version = "10.0.16";
+        hash = "sha512-dWpUAjuYWxDNQ/U1Aw2opzf1Fg8LrVSq83vdFAWnmLaZX0HTYaxx7lNSE1GBL7NqgKuQU+ilGHuSGRGXLKceVw==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-gD7+XB8vflUEf+dFChhWiqWy/AAN7FrQC00JsVisjBx9tJRQ/JP+HndC2NKU25+NknaY4EY7af3Y5+qUbUoJbA==";
+        version = "10.0.16";
+        hash = "sha512-mLE60lVKsNhLutoJMA1s5EWuIRjyQCpHq10VvLMJlK3hU/AmtS0MBwBO6OIXnML/dnk3wu9lXdcZjQdQgZ62WQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm";
-        version = "10.0.15";
-        hash = "sha512-Cix1dsoYT19/BK1WE4TskqhGBWovtkn99RDxjJkdLt6i2QhQMGG/VkAiYmg8/Vt8VAlCc3MbTBebeM8+mJo0MQ==";
+        version = "10.0.16";
+        hash = "sha512-bvZmDotc2jl4QNHgR5ixbNWjiNEv1MandXgW3IqhceIPTLu+mw61jLXdt7S9RoOeHbGNweITdTx32uU8G3r5nA==";
       })
     ];
     linux-musl-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.15";
-        hash = "sha512-Bxj4yZxW7h63lNRVpshqjVOB56XkecHGiH5OrTuVzNHj84bQ66TNJjI/rm4ccSin6ziNzwfRkkN/VJfIDYw/mg==";
+        version = "10.0.16";
+        hash = "sha512-9qTJC+HTO9PK/QhdvmJMfFUwqLw2xLac/3EWw2E2W1Mcl3q2nJx1UHN0hJSaeXU4c7n2F+fnZcFdhodlm/+wMg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-arm64";
-        version = "10.0.15";
-        hash = "sha512-zK2GyqW6fuhQq9l4H1mR15sj+A//hztmxD3v0naMAfwualkTGtfTq0icF72PyNz3slYnxaip5iu3ttSj3QbIAA==";
+        version = "10.0.16";
+        hash = "sha512-YCTHLkrxOzh2+Ch3ki7fjb7wUHl5wrN6S2wyLUlFX/fnz/5EEEcbAr8njs+/c95GAFBjNzGHeFjumfEFZUbCnw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64";
-        version = "10.0.15";
-        hash = "sha512-rxtESwR9IAtKdJ02FrtHpp9NftHRiqETlmaGrhV+Zo8y7AJaBR5AjEyjE8GVtxk62oZZqHoZ/qGaMDAL22Dx1w==";
+        version = "10.0.16";
+        hash = "sha512-HW2Try5xAUp0a/GnqntHiVWglOhqAmlCWxexuaZV7yaVqA4mE03d9GTgzrWWrCm2QVhU3F3M/1B88I/fdlYJMQ==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-ebiDf3DHztbbT+JOAszCjrMCjYLJhyla1aMSoH7K6R9tP0df+Y/DXd6adk4CxC9bybEWKKqFKvNHuWIrlt+UjA==";
+        version = "10.0.16";
+        hash = "sha512-iU6Wcy4FAcPZwyzFU5Rqby2u8hfQQyySEcwLZfuJfqFHYkM/tQsxp922YMHDIi8G5b7nYlzgKgC459DOt5Q4lw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-arm64";
-        version = "10.0.15";
-        hash = "sha512-qmngkzoRdmxBDQnDuMiFcAJSHbndDOAu7axjHO0xx50V03PUq6DyQQxVyIJY+Beg5AwZKMw8TPZz8qq85mxBoA==";
+        version = "10.0.16";
+        hash = "sha512-4xZc5kMkKSqf8/UlPU7n1DT5OKCt88jcufiTU0Y1fCafwQnw586toHCFBQ5y5GZXJoeaE9OxBcfJMD6QO95MKg==";
       })
     ];
     linux-musl-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64";
-        version = "10.0.15";
-        hash = "sha512-qrVl8vl8AS+MY3QKkHsJVb/uKJLkyM0W73AEV3qRdlAc4Gq8Ts72Wu4q6Fd5VxqrORbCxMhIrIYgQJ6LiKqg5Q==";
+        version = "10.0.16";
+        hash = "sha512-9mQcLh0bIar8PWew/xaiy2i4UViN3ab69yZM4RSRfRV52g1radaD4aVZCpwXfIRQx8i1vKVeKlYRi72YjjgOag==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.linux-musl-x64";
-        version = "10.0.15";
-        hash = "sha512-Agvs+RUfbhh8VHqyfrSC1PLDfl99NxnXe35HEKwwjkH3jwtwSN0CosrqPywejUZXn60dzDq2I3JPK7holLbkTA==";
+        version = "10.0.16";
+        hash = "sha512-ai/8yFLjor3OCYr7yV21SlrSAO/pG7lUIBFP84aeufWS3AzapNdJef1XiAXuYo6VGJz6/lzjWZfzOrgCzQVFDg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64";
-        version = "10.0.15";
-        hash = "sha512-V43dldTuoOqwzj+h/f3Ke4asd6BhqA2Uwe1RrernK/yYHhfKmTFcZvlHHJ7VgRlhRpXa6EAKL2Nct2pRkU2/qQ==";
+        version = "10.0.16";
+        hash = "sha512-pSPl40F+X7qbXFlxYen67IfZzSt6LA2lOE4Qm7cjz5eWtjPpCx5fmFyeVpLRQNga4YIr51xzmi3bQp3nktv3tg==";
       })
       (fetchNupkg {
         pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-hjmvEMymzDzFJDS56/N+STtUaghnxKEzqcz7JUOzpQlQAI6MOu/Y7ZT9kw0K8FwHoX2dYj+wDSM6FDN8VshPUg==";
+        version = "10.0.16";
+        hash = "sha512-mOLasCaQ5jagTxcl8mvz9lAk5hLUSbeNmUDvfrWgLYNRNDWI7SgLD99rgWU8y2kKk6r1854qVniwtGLb3gUzlw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.linux-musl-x64";
-        version = "10.0.15";
-        hash = "sha512-Xf11FFtDwG6pX6F5LSzzQ/vX34XIwQVtVPKUainOn96Tqc5JoyYnmvbE9425iAGJh4HzifFTr0YZKsQcZ7LH0w==";
+        version = "10.0.16";
+        hash = "sha512-Kt3jQl5X9NgaUpR3KAyovReC5oFqaRCeQxQcwoXnJI0v/+anhdYFTLM1FCEj07RJU6rYjlST4z8wZvolT3usSA==";
       })
     ];
     osx-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64";
-        version = "10.0.15";
-        hash = "sha512-fPJFHROvWAFOVqvFF9f2+JBasV8RcuRvu9hDZIz2Nm/mnkjbnfNSMnpDy2XZurjuN/fiiC64spsB4P7NWe9T9g==";
+        version = "10.0.16";
+        hash = "sha512-WXhhzZPSrGuhG5VC8Lplft4iJ6qT2Pbc+ohij/nYwEkFKHU2eV9pwjXxwxEc0X45ZsN2pX44BNJzaXwZY9zYEQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-arm64";
-        version = "10.0.15";
-        hash = "sha512-J8TsmON3LmqJhoazQ3ru6DcD3XMOvVT2uMCDRjoDYwIbgFOgTyJKDffJwUMhOJ9TA+UGvrXBMF08og/yC5BCgQ==";
+        version = "10.0.16";
+        hash = "sha512-xRj/fvYazGsnjnSfp9rx1xus/cL2rXuCofUZejklymOFftV9YzowWzmf3K/8i1LQqLY6DpIs6JnKNqwt93O3qg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-arm64";
-        version = "10.0.15";
-        hash = "sha512-UDRfvR+u0bf/7cn/gbFxOG+2Py6pAGXHBK4p//mrEGJopfTQ6cohTPL7LCcXdyaaOSMw0ggYfUwKh5EyjzTQmg==";
+        version = "10.0.16";
+        hash = "sha512-zdQgoEF81lBuXQgXSptvLOsRXzdI9PEutv8uFX42NzilKP/Yaug+r20uA1CbrECxwZ/wMwhi6UdZ171cyhlnMg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-FkWUXcvW3zYk4GOBGsx/BjwfOmZ7E2fGD5Mqpd9dB06Ty0KWwVmDlM3clnPi8gTSLduF3bazLCrvbN8MCWN7Lg==";
+        version = "10.0.16";
+        hash = "sha512-6mT1n1O8KdEJR0H6muhWfE+ZDNPBUX3O9qARm9+9kMkB9RhNurMxu2pO9iRQQLCnmk0P3jgWDIZ9+4jDBGZ0Ag==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-arm64";
-        version = "10.0.15";
-        hash = "sha512-baNkHis40XEh2XEdOPTJtqX/yHntmsBm7QSNTvYIObuaKlXsJmF06nBVOM3E8iNpRHpQwregEOQFCsjZQhM22w==";
+        version = "10.0.16";
+        hash = "sha512-KSLwghtOJG31E2/qwqFCliqKob5G5b5bRHlIBBu0xku2j0hN2WzyMsRmVZBXk54kIOHppaiRaopIRHw683ZSgg==";
       })
     ];
     osx-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.osx-x64";
-        version = "10.0.15";
-        hash = "sha512-Ug0Q36zsJiyFQCJFjWe/niTz5HCR8KQOmU98HmhlAZjy8Tp/bT5H04MZzXdNz5TbvlSEqiJCOZ5lT9SUj8vykw==";
+        version = "10.0.16";
+        hash = "sha512-PBdkUXFLPuj0kzAMGpHtYBQu2+6+Qe49oOTftD60H3F5VYjlekP02A2PQQxp8YSsRaggepdZ2Is77uAnkavumw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.osx-x64";
-        version = "10.0.15";
-        hash = "sha512-n9c7GRq+Zv91X8FMul/ZG+jlI/sN7ibL2S3DREQPeR9X54NOHZTWxY2tJX8Ik6Vc9sYTNAhsazFQVbhXyK+W9Q==";
+        version = "10.0.16";
+        hash = "sha512-RM80CDHPiB5tY0ztKq7h9W7KaXHHvNu/8mUJx7QeaKJNzS+mSAAIINMEZzFS2D2WHOgQrE2wo+axg6onvU3KxQ==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.osx-x64";
-        version = "10.0.15";
-        hash = "sha512-9C7IqzWTJkodw5bK4G+3XGCkwDeaTkG/sB5eNoFeOE5CdUDr40M+wykO5JcMr6iHaX1ilVoHxj6u6bRJAL7jTQ==";
+        version = "10.0.16";
+        hash = "sha512-xcuTfh9kXM/MKKrAVoC82w+ZykAc1NzIxb+e1lWvXmA0NvnXKeVXgaOagm78nj92vwyiQ4LVNwqZm427hLoegg==";
       })
       (fetchNupkg {
         pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-bHM2OclAV6vZlGyUebKdxKhPbOsBTxtf6/23bCNG3g2eBxCAuy+HU2IXAi6jFbY+j8gZ3uSobhCY6aZ6cjdr7g==";
+        version = "10.0.16";
+        hash = "sha512-2ncbTUEse/JnzbqtvhTr8dZ8/Eyzx850aH2qRED9cyf5mV4UF9bpN1ttBTIqNSM6oFQhGkOkty1xUkcyzQeDKw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.osx-x64";
-        version = "10.0.15";
-        hash = "sha512-Rqi9sp3stYmKVVev5f4F7WWX/AknkNQsQmPOJ10mA43934PCXrObkiT4xGmlRBQaoAv/9LEx99NDXENKpMlgqQ==";
+        version = "10.0.16";
+        hash = "sha512-cgYYSgxonrENU81JRjDXNbyGOjHJATmWW4ei9OG3aaVtPTeUi0ZKa8MZ8T7eC8oK029tytu2FztSqs/lOaXl3A==";
       })
     ];
     win-arm64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-arm64";
-        version = "10.0.15";
-        hash = "sha512-xrHAbD24dZjAt2BWjlXKiP4CGatb6Vw70z8kWs30GdpQWGn1M8nPZUPfyAnppgLavHerIw8Hi5D3G4ozgMMZcA==";
+        version = "10.0.16";
+        hash = "sha512-vPc5r+xo1bYsCI0cfbxNdKRkBa1yXDY907Ot6cxmpbQuxDsxOzXxinX6ubpsAi6621lbn/yBdeKaaG3TBkkTDA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-arm64";
-        version = "10.0.15";
-        hash = "sha512-5XLmA4VF93j8Gvtnh8P/Q9E24qAX7+rh4k2trsejbHuW6PkvxEzjnoZew3lv4+vRM345kkoEvTWbgMSM9+Rx7Q==";
+        version = "10.0.16";
+        hash = "sha512-egQ5BxaVWQ3Z6dl7CLnTL/+lewNA3YmHppdlNT/B9libMjglYB0dhTilwY8MCaBBPE3+5xMPCkNyB9DdigqLtg==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-arm64";
-        version = "10.0.15";
-        hash = "sha512-EJ1Qv3iyGDMmnHAOVHiRwDXYCGTLO1Jq0+EnNnqLh6fWunT5Xz1MZA5v0BPWDjqGUuE9Z/V0xm3E8WvEzAtYmA==";
+        version = "10.0.16";
+        hash = "sha512-BRPfBALf7C0/bu0KfVf9bDC5TSUcx+oLy3uBrSIKPQ7t6E7zAyUgEAysNI6M5xauTdqPqtTRRzHfDr1IxQsGxg==";
       })
       (fetchNupkg {
         pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-i9/tW1JXz2B7lPk9XxJl3DT5p+uK7YjoyyVt0/QST3BnU379bzIqP5ezkiymhfUD0SeWFe42eDDaCv3dZMlVZA==";
+        version = "10.0.16";
+        hash = "sha512-+8d/zobGEO8IrL4Rb0U511jQgt7ksS2woFb2/TpU2PyXeCYXUPB2wV7s0a2wntdGjZZmVZ7UxVRXvlqg30B7eA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-arm64";
-        version = "10.0.15";
-        hash = "sha512-K1wEdFIwMPoG3lOR/Wr1ng6zg6MOSC9Xe4K8mm9BQTY4HFn7Wvg1MoIT9/kLoUrLWrlds5rtTXLBcl1+RAnZhw==";
+        version = "10.0.16";
+        hash = "sha512-oYulTfbLhiQ8ST89R5lRxEv90aPjypLEo/eTiINo/WU1mAG9vEZ80GKwvkcVeHMWrMKT7e9bSDu1nrJmX/Q4Gw==";
       })
     ];
     win-x64 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x64";
-        version = "10.0.15";
-        hash = "sha512-GbC1BsO6jqVOj7LrAagG7x4Qi9rFt7ylOEHqXmZw+k9zeKMAlt8A4QBHt0C6XDg/cN93LBsL/WWTPEZAnEWJ7g==";
+        version = "10.0.16";
+        hash = "sha512-CMcHZJagMnY4EbghsW3GXoGj5NVbxqEpKARSWPXnFoyZAogGrHsTb0dJR6iwJEUkh02C5DqhqNu1rb1oZ565nw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x64";
-        version = "10.0.15";
-        hash = "sha512-V8gSxJdJ3p167B4PbNNJyTckE89iv74T4adJmX1V3d+Ko8HmXVLZxCoYJeNjO5mER9wmG83OVoFzKGGwPe772A==";
+        version = "10.0.16";
+        hash = "sha512-FA8DSWVEJ9Skq8/aHvJjddf8/yeOthgNK0EO82vMq+y9vr7hlLAD8ZA3Nw6IQU0kyWF2aLfo2yt9eZL/U3IvZA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x64";
-        version = "10.0.15";
-        hash = "sha512-MEGAkRGHrAXYA2t/Lo0mDxH+/O5NLqgWTcVh70iOZJTpoOCL/jKfOgDqYoDi3W9WcnviL4DhMl+5lWC8cxttSw==";
+        version = "10.0.16";
+        hash = "sha512-gnVIqE78xDQTDYvgtPmXeD34YvMTOsNE31MFmnYTA3C+WtfW89ZOdaNaSsA44q5dKJwxEtxy1WKgVhJQmFxW9A==";
       })
       (fetchNupkg {
         pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-ynMqKTl21Mfoo+PW/0YQj64sTMlxuMQaTAkyfj2kYC5+JCAwGn59cBWaslev3l8hX4dFB62VwgMXBEItTTsn0Q==";
+        version = "10.0.16";
+        hash = "sha512-AlZsCHrR5l/DlthHlW23W5prZdpLYEot0gEWDoElkhbEiz/BEW5D5ZM4V4+zMamcuPdg/NC8OXCp/h2O46u8jA==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x64";
-        version = "10.0.15";
-        hash = "sha512-6SGRVVrUH0xToHEXymcNnsvaojZunYTYNFZmRk1/eYLLTD133zbCAQxZCzHLAIjKS4AEMQmor8wDouuNloyR/A==";
+        version = "10.0.16";
+        hash = "sha512-6Kd3q0lsxK1YpVmCe8/1C7pT3PesT5t5iOV8jtTuoJpBedk9pI+b2XbSAVPfffB8m+JLmg7yXK1rAd/J1bLmiw==";
       })
     ];
     win-x86 = [
       (fetchNupkg {
         pname = "Microsoft.AspNetCore.App.Runtime.win-x86";
-        version = "10.0.15";
-        hash = "sha512-1NDKdmctkXJzc39c8j8uZqH9h0We8C5K/wrh/Tum3aVURjKHEcfr/q4yk4QFPTpoCWn37hAw3o++PEmhn3cJ5w==";
+        version = "10.0.16";
+        hash = "sha512-XDVuPo5j294tbH5XmbtFJWTdTGhUY4oz+5Sivf4XGSWDwX+vRBAf6dKWbkNu99UTG8Bkiq619nNX9AWuMW0Isw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Host.win-x86";
-        version = "10.0.15";
-        hash = "sha512-NO097kukCfYvK0lblA9MEgxEmmFH4a8fA19Azy+ch92Q+YzeO4l6JRCrpSyRk3tV4taZtjQ9ELscT/KfXwOzAw==";
+        version = "10.0.16";
+        hash = "sha512-Y3YMAURk72twiFFTfjuBLpbPqiiTxu49M+8jN1wuK/6W0653GRxwmyiSJN6ZSG+Lr6rPSj/8Elck2ts0sMo66w==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.win-x86";
-        version = "10.0.15";
-        hash = "sha512-Gj6wMMIyHpVRXpriPhsfnOvG7R85Ur0jtW+tZe/NZC8z/4Xdtr82SfDnSGSZOadT6W/2S7qxRpDl2A1BEAw1Vg==";
+        version = "10.0.16";
+        hash = "sha512-ghoDzIOy3vAQsRp98JiemlFkFBRM2btUHLNFepz37dfGWPtzFVSCOjBej0IM73ShAeO+BmA5zwFLE7OrNRmRbg==";
       })
       (fetchNupkg {
         pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost";
-        version = "10.0.15";
-        hash = "sha512-pFf0GF7eF5DW53tz4IDhyV5uq7DXWWvsHn9VT29SKVkRDwAgXs0579BhDkWAnYYYlvop6JWcl1C9udtyjreREw==";
+        version = "10.0.16";
+        hash = "sha512-VTPcNLWFteyFfUPkyNw7vp92ywKfYTggqwIqwNFg5LgbRittTkHpfURvuXTS2p8oEwEkMtUPC+FwhR18DXzgJw==";
       })
       (fetchNupkg {
         pname = "Microsoft.NETCore.App.Runtime.NativeAOT.win-x86";
-        version = "10.0.15";
-        hash = "sha512-Te6OIIdulPAg0PUpOqhu4sHxIiImsBjMpoDdM1Ibe2U4OAOPPKJYP9IzvrrSyhhr4J62pA+tFPhg6tWzqMrqCQ==";
+        version = "10.0.16";
+        hash = "sha512-bXXObUT/8cWWvNG6Aynrb7tVeDnGkvC8hPp3guoGz3RumIo+WPHd13I9QJ7hLbBaQMBPOpWTfE9gyqJZS9tjng==";
       })
     ];
   };
 
 in
 rec {
-  release_10_0 = "10.0.15";
+  release_10_0 = "10.0.16";
 
   aspnetcore_10_0 = buildAspNetCore {
-    version = "10.0.15";
+    version = "10.0.16";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-arm.tar.gz";
-        hash = "sha512-SHpwfo4WCAQk4jn7juq8yqnZGlIBlzItKN6NHcFe0h7czi3hX3fuj6d24n8UcIr9xfot+rx1zvRZhyGX3mCliQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-arm.tar.gz";
+        hash = "sha512-fYvUkoGTJb0fYXvafMxRHacOVpC/HHcNx6zKqUrobrzwq8n26vTVKzh5nmy3d+ruzd1NgcCrdvVholV6tFm9Yg==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-arm64.tar.gz";
-        hash = "sha512-HYKmgihxwOdQ0tPTubJ2V9JKIIPrmZwveLObDNEIYheMssbSH5QVec1SG69XOKeNM3jldUxYlak9dUYTXrQOxg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-arm64.tar.gz";
+        hash = "sha512-j3ttM1Dpxzh/pV3I3rGcinl0YnFNODQ/AW72w4jMeMOLyfxd+l4xfyCY3NlopD3ReS39zfJdKb0Vh+ax+9PQ9g==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-x64.tar.gz";
-        hash = "sha512-cEdRxtZxtyCTWhiEno8QzbaThUnpzyVJMFDryDipXrXLHKqZNtLtrjuFxZdXeO2SbptzbjolgthhQRurujIpww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-x64.tar.gz";
+        hash = "sha512-g7P7XHMNEY49/COz7DvFKzNAv3k6c+0WweTRX8i6+F6+S01S9cotxULdpnpVwGC8iREgS6LzIX1LZEuWbPGqcg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-musl-arm.tar.gz";
-        hash = "sha512-t+zPkndG7vszFffFK3iM7eLpts4EERxBUk6tTIlDDx3cV0k3OoiVHtdZLmXEm1FO8uG2pT5jeYWni6nr+8WK1w==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-musl-arm.tar.gz";
+        hash = "sha512-pL2QB3+bdmxkxz37EvcdgNnxczUBFupVZWdSNTEokE0XILPhheJ7dNS/isoUaVP+ELzappIQlg7hE3/IupWUGg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-musl-arm64.tar.gz";
-        hash = "sha512-/BH7OGvoQfSx2EsaleaLuVF3+tIo5W4hWlzRlu8kYPP7NUyPL0jRMqpx9naCmq9APi9Ub+XiDC048Je+DGTnuQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-musl-arm64.tar.gz";
+        hash = "sha512-vtw0Te8XWzjgGhcJAkyVArhlD41om+UCZqRIhi7gK3S0cfSvQRVJ8TgXOi53b9ti9YjVhhAJtFJSGlCd1brqIQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-linux-musl-x64.tar.gz";
-        hash = "sha512-DEYIJZyZI2vLhgwUW4eUxyxoF9AdTtCtITK3jNkOE8ZSc0Htt4ezjZ4DgtgGthv7sXC5lRzsaNEEOED/F2+pCw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-linux-musl-x64.tar.gz";
+        hash = "sha512-Fm9LShJY4ZaqBTiqp33uJCWCI2db+ZnaTMKxEvYPbujh1mAb4HL1JP6GgbsX0kjrqNx8zitcjdCOCMUIkq8GKQ==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-osx-arm64.tar.gz";
-        hash = "sha512-aLjSAb4S49j4vZ47D1m1AJf7Og01svWZomm7Ju111bfDwArs0PxZebwiRVlVC2lKvgR9T5Ysy1i1DphfB+39cg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-osx-arm64.tar.gz";
+        hash = "sha512-TkGHeocVjLKGfeQ4InRxoa/Nyz5+wELYnUWLXgs1GR9pQ0a+f/hdysMcvQ3GRnq6I4HBi4b5uH6ZyVbbQO+E6g==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.15/aspnetcore-runtime-10.0.15-osx-x64.tar.gz";
-        hash = "sha512-WYGj/kMoWwJ3RY27M+xsPNtWH23jfvfMLRWjtcLWCGJYhxJMx/MbrkEqN7PMRD/odnFtgJ84mD+RJNK14zTHww==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.16/aspnetcore-runtime-10.0.16-osx-x64.tar.gz";
+        hash = "sha512-fu9wHbzFr2CT5YN129NpBQxeU+Pjq0psj6xgnR2LuM+OycUlB02vtY/H0NCCm73fQKZE6WsWtzpCArLMgK+7ug==";
       };
     };
   };
 
   runtime_10_0 = buildNetRuntime {
-    version = "10.0.15";
+    version = "10.0.16";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-arm.tar.gz";
-        hash = "sha512-6/hN41Lz45CIgmbnXOQFfe4c0PxX3Ayw/syFDhvJ47e9v5VctLIPmX7lkmCoeJJvkUm21jeFDM/gUMulMS/WeA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-arm.tar.gz";
+        hash = "sha512-PTrfrQstc2AkKEBGhcg4taqU2P9gvqmy7QwOVHQrkvdgkQ6EquXFIRLhAYT2UnLWNtt4ZzoE5ByjiQiPNLsVgw==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-arm64.tar.gz";
-        hash = "sha512-4ui5B9nrbCOczPXB/mf9mnLFb93M7cqbpByKU/8DQpOzNf3Z96tQTwm/ez8WXg0U40/J6h8GzA6G0N+wbSdLag==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-arm64.tar.gz";
+        hash = "sha512-tJ4Kyy7IwMDUexDXqu9NQA879iGCO/NSLlifo//ir9JyihuEBe9bwt9v9dBOx3OJh4vAwONR0v4Hv6xuG4iVxw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-x64.tar.gz";
-        hash = "sha512-qQF311vIkfcaqBTd47z3ajVvWlBoJGafGJF1RFeVSj0Tty88oEyY+g/liFFKWngfioexeTDugCEFwU+e2ygxig==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-x64.tar.gz";
+        hash = "sha512-tM2FChouNSVCIDcu6CX+yiAt8/UdhpwU57mOo0juElw7vE9vpBJw9zBB06FnysIBDxSKouMHDHeR7rda1wYmXQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-musl-arm.tar.gz";
-        hash = "sha512-7AbOVk5ZTC1AOZnr0p0sB9f8bVcKmxq3bQdoGHo7G/84RwP57av5pe0iZhml+lqDG76Za/EMiFe59a+qydQ06A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-musl-arm.tar.gz";
+        hash = "sha512-gG5NI6gLiJwQBINJlOyn+Nb1eCM1vyXz+RIFESnTnVrjHdbxDlykHN0uyvIxSUBxSiLO4D+sD/rFjjxe5fGvyQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-musl-arm64.tar.gz";
-        hash = "sha512-hH49OZIUj6RR9yCiIHdpV8V2Qd3y14M+uVUuwmY2Hjwh8QOGemeAeWxQu62/jOwhxCHTus2fk9pz07HnHxG4rw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-musl-arm64.tar.gz";
+        hash = "sha512-EZBsBoMjhJjqQ0lU4xEchCYePOBJUOn3r4nVwZquPSuFczIQXyLPQTTPxfnmLLi+YVv5M0pevb5lzkEJ81j5ZQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-linux-musl-x64.tar.gz";
-        hash = "sha512-3KVZ1CZd6sCh8W+fTjGnXyIQpx/29isBMc8Nq97OzKGTyKfq9aG/QpG0Swr7E5U7JLodjlis0L+A6z8UjCNZTg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-linux-musl-x64.tar.gz";
+        hash = "sha512-KdQKYbsleZoOXaRH6xd9Hjnq87Eaf4S//je+SfpcqWr8GJHH/aqHHLBTBjwWT7e8Hvgl8fk10rQc0nsnmVteSw==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-osx-arm64.tar.gz";
-        hash = "sha512-GFwmTZ5F8U2owLK0miTTp66kcZmag67teivxZEMCkqq8FdnCLS60SyZXak4zHKD2tWSAXrL2WI1aKQ8Ca4bM4A==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-osx-arm64.tar.gz";
+        hash = "sha512-Mzc+M8VDliwCk2dhwfXw+nZolrUD+Hi8S2vLFTF18VleJ4jECpyFkr/DOM/BMIAYlmjMm5fbo5bYNw3uG6cn9w==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.15/dotnet-runtime-10.0.15-osx-x64.tar.gz";
-        hash = "sha512-ErAh39pnKKsiK751m5ubbsVf82bucwmiHuYtOFya1RYRimsRgFgrByz9YINealiNbVnG2kWsn9qq/++LZYwpKg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-osx-x64.tar.gz";
+        hash = "sha512-0O4oBxIXKOAeBSD46Hxs7D8LRQyG5s60HlK3PfKgLPXxPZhF98LfAIWukzRnEMTeEskd2v4HnTNvXOeLmi+lyw==";
       };
     };
   };
 
   sdk_10_0_4xx = buildNetSdk {
-    version = "10.0.404";
+    version = "10.0.405";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-arm.tar.gz";
-        hash = "sha512-iELJMgGOzSQqJxKBg6iflylnHAf9O1oOpqEUkomr/REFcqWkiOv6Taa5tiErqU3Ahax8YG3U59UEuKSmxUz3QQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-arm.tar.gz";
+        hash = "sha512-mDK8N130w5X9taoDPqpp/CSzZf+5Q1rr+AfkZrpgRx52K9PDTQs9fSpnVZkmqgTCUObbVl++53xZICOQBvoajQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-arm64.tar.gz";
-        hash = "sha512-NTOjhp2iGcrEXFZ6raw9jpbN8cagT+HB1f3u/qXUWvhCRIjwFEcw0RtKdR961Ub7EeTCsnJc2EAe/ucmcR+PEQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-arm64.tar.gz";
+        hash = "sha512-7dEcZxIMAcpWdUf16vAY+/9trX878JslKLgfTlLJmuyTG+OkhlUleLmIk37z+r96CX6dn9yRRzx5UDrjzujXuw==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-x64.tar.gz";
-        hash = "sha512-V30OsX/sM9ApEExcY6GrCszD4od2J0q+8iGNusWvGNIQm1QG0msx129cJFIV47oJJqlMICRsZyxBhHyeHrHcUA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-x64.tar.gz";
+        hash = "sha512-BBlNl8CONxuakfoGF60j3GsijT98d2IBwBrxQz1Wn5Xz8wyIxmF8O7xw9U64tMQzOosCvbPsgPtoTc5U4qN9pQ==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-musl-arm.tar.gz";
-        hash = "sha512-TWot5RZcfthY15o+V56Caj3PXExh8aMzyplCmU8reU+KkNHhgmCiBf6rVV7/SF70KDfLIs51sJqoqcf90aM2fw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-musl-arm.tar.gz";
+        hash = "sha512-Ppx+JYJjyuC2c+ymJ1Ko5Sfh1OKxeG8jUqMvnFBt8/ZmAcviSCNWSTUKQv0Rz5s9g4MyfL4Tj2nD5vnn5HASjQ==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-musl-arm64.tar.gz";
-        hash = "sha512-s52hm2E0GQ7QuRB8BcmMWFhvT3d4LEsOPjbGJ0otWVKPZ0EsKwy7knqRQ3gXf3Y8tmK0NcW+9irVws2GpCLIdw==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-musl-arm64.tar.gz";
+        hash = "sha512-QeubtQKE2EAOUnpUWb08uC6nU6EzzI4enZJjvTHkQS+B53qA1SAv+YgK4Q9s+90L0bzPKIvPXbeVh28bfL4SIQ==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-linux-musl-x64.tar.gz";
-        hash = "sha512-aK2l/Y+itl9Vw9scLnc9/JRoyYKMu1b8YAFRQVzCsRajKAT5ruuCyhoyKeOCGve1sHTV40SHsoB2MLXAD1HYAQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-linux-musl-x64.tar.gz";
+        hash = "sha512-195y6brR+iWgMW9fTt74AZ4gNfkys+XmcjOTFbaPt0ovBskMzmVDeXu7sPonMiQuJ/PirNE7VG6yWqI44mENfg==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-osx-arm64.tar.gz";
-        hash = "sha512-HJoT9iXQwI8I71pTWXurq+PSRzUn6Y2yGZIQlAxp3V/FmaOaTXww6/KXyiM0qBsvZLm/Bf+ZWF3pr0pdhSFelg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-osx-arm64.tar.gz";
+        hash = "sha512-STD949BcgF6oEZU9GP2tY53FsG2GWiSly/oZVS7BNrXNMHldc8nKxd9Ox+P4ySNt8VTS7bPuOtvuAVb2dM9FQw==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-osx-x64.tar.gz";
-        hash = "sha512-iMpdrFBWK2GfhSsbmEX4UkPwBDS+UtIUnbGKtNwF9Sfz/Kjh2sguh7nutGqY3hukptYScUyvIiLze5Wu67YRtg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.405/dotnet-sdk-10.0.405-osx-x64.tar.gz";
+        hash = "sha512-e/q7syJb+Ukyu8IuK9c2tBmMRBGEXeJeDyDIkKzAGNN0iTLiQxEKN40yjk/vRoaeSE10B4sYD79Zb13tItt35Q==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
@@ -583,39 +583,39 @@ rec {
   };
 
   sdk_10_0_1xx = buildNetSdk {
-    version = "10.0.115";
+    version = "10.0.116";
     srcs = {
       linux-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-arm.tar.gz";
-        hash = "sha512-ze3yn7a4B14cYxGTqWn+uzwD2NPsDpJ1GWdPaOAcSEo43JFhtxRm4jpCUSYKfesD1Puv9NvVjszVXaYOJTO+og==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-arm.tar.gz";
+        hash = "sha512-l4GzQSrfLlCR/dwQ946jTW3b1FU2+ITabTtkqhRwHaxBoXIbOcbO5imootjUcPtvpd4X2wV0oY47XJ1MNsxoIQ==";
       };
       linux-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-arm64.tar.gz";
-        hash = "sha512-PS/GGjkT47pl8cYYjwoZPFjrIZwx/dGaDQerL07GY/w8UzjtM4KUG6xF9mbGybWNkIKnRkIjJE48pLGCldFkoA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-arm64.tar.gz";
+        hash = "sha512-Ez45QJ78sCgGoD5iTc2rShVIFK3fDVr5xAT9Z/Ve4nVWMhNLfdU8YVPXHfXkfdStc3EIYsjQoo+KvA/C5whEqA==";
       };
       linux-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-x64.tar.gz";
-        hash = "sha512-Ab8EjPBJWnzna+B7liPThcnZ8XIjfQJn3tJcMfSxlgTXTx0yjQ7l/mvPsjyyDEH7ByybhPzmWCwg7bHj2T6gEg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-x64.tar.gz";
+        hash = "sha512-izOKdTk9Tj0bD72QMNrP5qTGcBySP5c0uS6HFr1EypXc+MDpJ4pJULQpXVHS0c4JAJ6fv9xcuzI28eKna49OEg==";
       };
       linux-musl-arm = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-musl-arm.tar.gz";
-        hash = "sha512-+JPIHKBgiS3+SeC2WvzGyvbOXuV94m0w3PZ5s/tnfT/WRv4en21ht9xObhxt8w6FMQ484V2pk+lM77mZ3ZhonQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-musl-arm.tar.gz";
+        hash = "sha512-E00mVWCHfVVJTJMHOR3OBQ1HQ/qjZT4rrbQhOnWnNbC1Ih5mpSCFSMU3Ps8v8m9mFqkD8tHfJBO4J0fM7/HrEg==";
       };
       linux-musl-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-musl-arm64.tar.gz";
-        hash = "sha512-czCcoaKNrnIQmLSze4HgPlukaMdC7K8uO2GaYCV+zkTWwC6txw4nFuC1QeWqU9OnP+EPalKt3EjioKMtwuu8EA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-musl-arm64.tar.gz";
+        hash = "sha512-rQH9N1h3BpnVQjzkkVCutC6Emzsfm7bBX8xn0TP75gUyDDD684+hfZfifSLqLvZOAtfrvyaM/ZG5YPpDmDwlfw==";
       };
       linux-musl-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-linux-musl-x64.tar.gz";
-        hash = "sha512-W2N5L66oC/j+90Bpu6rtQyvhzc3b26xPSDM3CtekDmtZL/j7yjjCvXjMfnutUQ6HegBgISJto8t9EMAOg/lmlg==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-linux-musl-x64.tar.gz";
+        hash = "sha512-ZpzI+b+wcynNg0bE8ZZgRR7pqYLQspqs3TYnjvqqSeJRtbn2PturpcGFWjQqTCi0eozEPpME8Pqn+Fb8Duvj3g==";
       };
       osx-arm64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-osx-arm64.tar.gz";
-        hash = "sha512-om4EkynKLgkSiCu10tI0K3jeibQDA99Gokl3R0WiZanv8F5PNOaGmitht8j8YoLpPQBtEE9pQz4gjcjHyXkeHQ==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-osx-arm64.tar.gz";
+        hash = "sha512-j2oBBJx8A7xjyfh5STUml00N5aQPVfL7ugAYm96rLYOQoCKidWp0RXDjEFb4GuhI8G5iF+frqFxGx6PcJVrLxA==";
       };
       osx-x64 = {
-        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.115/dotnet-sdk-10.0.115-osx-x64.tar.gz";
-        hash = "sha512-GTWqAqUrFgRZbAo2OB3IdzMIb8ilk1dI0QvH/lg8k66joW64BubVRFPq4gLIKybO7CxbOcTHGmdN3aDRI0OYxA==";
+        url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.116/dotnet-sdk-10.0.116-osx-x64.tar.gz";
+        hash = "sha512-BJfWADtVCGh+IJrnfccRXh1jfMpg2zIi7RcKWfhVLgIeoj/txyV/bktFfkgGECTo6UvtTmMMwBPAKiXiwsiqmQ==";
       };
     };
     inherit commonPackages hostPackages targetPackages;
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 111368dc095a..dba8d711c404 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -427,18 +427,6 @@ stdenv.mkDerivation {
     # copy the patched script into runtime
     # v10+ does this itself in UpdateEngCommonFiles
     cp src/{arcade,runtime}/eng/common/native/init-compiler.sh
-  ''
-  + lib.optionalString (lib.versionAtLeast version "10.0.402" && lib.versionOlder version "11") ''
-    # https://github.com/dotnet/dotnet/issues/10416
-    substituteInPlace \
-      src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj \
-        --replace-fail ';$(NetMinimum)' ""
-  ''
-  + lib.optionalString (lib.versionAtLeast version "10" && lib.versionOlder version "11") ''
-    # https://github.com/dotnet/source-build/issues/5691
-    substituteInPlace \
-      Directory.Build.rsp \
-        --replace-fail ' -warnAsError -warnNotAsError:"NU1901;NU1902;NU1903"' ""
   '';
 
   prepFlags = [
