From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 5.0.0.2997 -> 5.0.0.3190
Date: Tue, 15 Dec 2026 21:11:51 +0000
Message-ID: <602958.patch.76852838556c@nixpkgs.nixlore.dev>
In-Reply-To: <602958@nixpkgs.nixlore.dev>
References: <602958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602958/commits/76852838556cec08a6b464b9be220565e217c298
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/deps.json   | 181 +++++++++++++++--------------
 pkgs/by-name/so/sonarr/package.nix |   6 +-
 2 files changed, 96 insertions(+), 91 deletions(-)

diff --git a/pkgs/by-name/so/sonarr/deps.json b/pkgs/by-name/so/sonarr/deps.json
index ab17b8191380..2f3aeada5844 100644
--- a/pkgs/by-name/so/sonarr/deps.json
+++ b/pkgs/by-name/so/sonarr/deps.json
@@ -16,8 +16,8 @@
   },
   {
     "pname": "Dapper",
-    "version": "2.1.89",
-    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "Diacritical.Net",
@@ -91,8 +91,8 @@
   },
   {
     "pname": "GitHubActionsTestLogger",
-    "version": "3.0.5",
-    "hash": "sha256-iXDlSqdeFKspZn1vU5z3aL2EmDVkp5YE8SWg/ukP1BI="
+    "version": "3.0.6",
+    "hash": "sha256-iSUNeZnHR3nJc6WYHXqSalQkHh8QqumBFDoMtr9N2Ow="
   },
   {
     "pname": "Ical.Net",
@@ -131,18 +131,23 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.15",
-    "hash": "sha256-+5SqGVwHl9fznbtL4axw17YskkEbEueSRtgzLepnD14="
+    "version": "10.0.16",
+    "hash": "sha256-Bkgt6fHDeMaviWYSPWybgrh2h0g2gokmuNi4g1i16FQ="
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "10.0.15",
-    "hash": "sha256-ov2FsLKlvT5hmAxduWU1fkFla38NF7xIAczeYet5XnU="
+    "version": "10.0.16",
+    "hash": "sha256-Wsa78BvqosYMFdhycPDzjfyLp9LIY9VjuiQnTS93eog="
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.KeyDerivation",
-    "version": "10.0.15",
-    "hash": "sha256-9SBOAjkaQqYAONGLGZ53340p1MK8+a9nLstIrpPKcRo="
+    "version": "10.0.16",
+    "hash": "sha256-a/q8xYE3SoWGHISE4FQaXDBDUhUyECy1DW6okkt/bFo="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.16",
+    "hash": "sha256-lAKHXw65+4xKMUsz9p5ARt1HH7FjpoaaWUjl+awR2Xs="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -151,18 +156,18 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.12.0",
-    "hash": "sha256-hxJgGyot2CRVmTcJfuLGyRWRK3Yx5GhzeTs01nxJC0E="
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.15",
-    "hash": "sha256-M2WUAYW8Zesq1CZvBGoeBZKQ9XtFB/oLVEQqzCa0kTY="
+    "version": "10.0.16",
+    "hash": "sha256-NT+hXOzF4BVvwBczUZSnR99NMPISOycLqCCbL18GvkE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
+    "version": "10.0.16",
+    "hash": "sha256-X/6Gw3Ptors1yPczlzWQWPY4IA9vh03AgtNdysqpi10="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -171,38 +176,38 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.15",
-    "hash": "sha256-9AAXY881gvlRNGFBiddppVceQekY03k3hzZEgs/hXV4="
+    "version": "10.0.16",
+    "hash": "sha256-tDC4nKHIReIltQkKilGpHcl/9I9QpbaWXCR/6ebsBj8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.CommandLine",
-    "version": "10.0.15",
-    "hash": "sha256-ss72UwGapbz8xZhPk8xr0+AyT3HxcmqMu/iPhOk5xoU="
+    "version": "10.0.16",
+    "hash": "sha256-bGW2f2H3b+s7QVTfLfUdmt+ExQVIUI8X3YZ2Q+3+VFU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
-    "version": "10.0.15",
-    "hash": "sha256-0mNvwcH0gmuHyT3zqK62V/2xhvzcOn/i99ixC1qQkQ0="
+    "version": "10.0.16",
+    "hash": "sha256-CO5QdwZ4H+0yu3UIbMOtp4v4YwNaxJb8tNaXpZvLzmU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.15",
-    "hash": "sha256-yfZTqMRNMRmMdqOg9W/PxKlODhr0NheKqpPU871rXcQ="
+    "version": "10.0.16",
+    "hash": "sha256-MoKMwUsxvbV2qKEK7KXh8xIbPFN5gxfHbJ5145gTkik="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.15",
-    "hash": "sha256-A3PiRbtZqMADXFX/hvC+INVRnbtQHmrQouLWazmpxj8="
+    "version": "10.0.16",
+    "hash": "sha256-4p0vqM/zEPP7GaeA1zxjBT2StGj/nXH6v3h2/GptWTs="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.UserSecrets",
-    "version": "10.0.15",
-    "hash": "sha256-KbU8xVb+BvZ1miJpxLfrLIteCONkzA9ia1r7yfQN9c8="
+    "version": "10.0.16",
+    "hash": "sha256-Ncm7pjV6fqutlZ9nxnVbFvPks1ZitS4e26TKTv+PyPA="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.15",
-    "hash": "sha256-2rEiL9H3hUhp7QxzAvhUVsMzNwEVIjq4IksvXSv7Yhg="
+    "version": "10.0.16",
+    "hash": "sha256-aLt0OZm1GoEz40cd3Sa282IUewf1IxFKN+/157NImPc="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -211,8 +216,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
+    "version": "10.0.16",
+    "hash": "sha256-IdrVCcOq3GhfvCWCwAJc1HuOiqw+IimMQntqiOhxO5o="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -231,48 +236,48 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.15",
-    "hash": "sha256-TOTvZ8AxwC9JISgDqnDnl4dBZ7hiCSUR7pEAVFd5mxE="
+    "version": "10.0.16",
+    "hash": "sha256-aZYZv7vIkpU4ri0rpfXGPdR2MA3D6kn8r6RfGHGrii8="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-vzVIGRfekcbSGX1+m+SlMb7QjjvcWiwYA9EDD5tetg4="
+    "version": "10.0.16",
+    "hash": "sha256-62XKCdjxzW17VFRRegelmdaoXWQN1B4WM95kR/m8wUI="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-Vpe5Zqt2d1/+ipiIXxs43rTUYBpn3kItN4hatEG5jBo="
+    "version": "10.0.16",
+    "hash": "sha256-Bvaizs8mMrS4SiVAHo7aGv09y6AHFbDosPQ2C6XsqnE="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.15",
-    "hash": "sha256-wJxPEc1nfphFxfNEg4nzH4i0zMqwLHTF9UQ7hezEREE="
+    "version": "10.0.16",
+    "hash": "sha256-q4oav86+v5Vn6kNOs4ahB98xSEZ1+tU1ES7f8CJW2LM="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.15",
-    "hash": "sha256-ddnpDCDOyLzB8w5TilQXgzQ5KTcZnjWoMMmFSwdtz+M="
+    "version": "10.0.16",
+    "hash": "sha256-vKdm30bXtpVKXvc8WqT5ttXVS1qFjVRMBHcQlT728uE="
   },
   {
     "pname": "Microsoft.Extensions.Hosting",
-    "version": "10.0.15",
-    "hash": "sha256-ZqwUxQXmEvN2ov5fz+yZJYi2pMHOgsZKQn/iSqRHUCw="
+    "version": "10.0.16",
+    "hash": "sha256-hkYD9GgSaJ+E1WX/2JcsXgmwSnNCTZzDrTquYECXJCs="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
+    "version": "10.0.16",
+    "hash": "sha256-+D1hAZA9dGkMvKAm4QgmB2wT9ldiPV4+tnm4ttv72+8="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.WindowsServices",
-    "version": "10.0.15",
-    "hash": "sha256-MyobZTldtoMuHoq+ALKP8wmZki6rmBHc6pgEc74OGW4="
+    "version": "10.0.16",
+    "hash": "sha256-G0nBFeuDOYHLCbwgZK2KTFKAYl89L3FF1w8wkZw5wGU="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.15",
-    "hash": "sha256-NSSLSqMBermOw7x+9jq0Apx+ogj9WDPcfW7AG3jwfwQ="
+    "version": "10.0.16",
+    "hash": "sha256-TLZD9AiFcgkVY/sxp474oxYIEtvuA9sjShztsp+BmU4="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -286,8 +291,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
+    "version": "10.0.16",
+    "hash": "sha256-lyPsmBWMQr2t7QyEn9NUnoqtSDM+wAHEaw0TP4sG9OQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -296,33 +301,33 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
-    "version": "10.0.15",
-    "hash": "sha256-WBPDcWb0LBYbK0Fv1LGRxObna/JC5QYMW3AFcUidIV0="
+    "version": "10.0.16",
+    "hash": "sha256-XvSBgs/E1ylv28N+qPoKOvBjv1p2M2Tp5EYjixAKd6Q="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Console",
-    "version": "10.0.15",
-    "hash": "sha256-WktMpzA4YVsIR1C5maaby7au+aG1muGuRfJcz2mRZZM="
+    "version": "10.0.16",
+    "hash": "sha256-iGUHnwJDiflZgog6lNHjFB6XPG2K6OwjPvmIn9jfk20="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Debug",
-    "version": "10.0.15",
-    "hash": "sha256-0J1uu+3vPv+rZGib88w0+oGugngdphRQjX15FOK0PpI="
+    "version": "10.0.16",
+    "hash": "sha256-6WAzMPNAChTKj6x5FKP1MnhubDTyVLSlD5vkJaKv3ZU="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventLog",
-    "version": "10.0.15",
-    "hash": "sha256-xvlhQd0W2ZgZdPRvvp5U98A11CLYpZ7i72k6Wr5oXuI="
+    "version": "10.0.16",
+    "hash": "sha256-bxOn67rXqgLsWYZzQfjqALN47p+VmOMJ7z6hmNkAOdA="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventSource",
-    "version": "10.0.15",
-    "hash": "sha256-lhRmVOh/MeDyNu9WKu4+B1lS2+T8hsMQAQHmKQbc13c="
+    "version": "10.0.16",
+    "hash": "sha256-+H5dU0rFEGiMR+f2N7aSU7UFBlUfj2j/4QaXNhfrHM0="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.15",
-    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
+    "version": "10.0.16",
+    "hash": "sha256-T5DQhXncd5HaOVz6WUOCPU+PjgMRUCUODtWiqNGZhoA="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -331,13 +336,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.15",
-    "hash": "sha256-EZmK7c5qcqiW8t2zIi8XNFhXKq4ef+4UOoZ7k6q5L/A="
+    "version": "10.0.16",
+    "hash": "sha256-F5zgjg4XSczmwgbFIg5mcqFcRPE/+DzogKFrfriFoIA="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.15",
-    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
+    "version": "10.0.16",
+    "hash": "sha256-lAwjv417J6mbvLKy3QfeT5ORTiTPoElMi/uSE1CRP/Q="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -376,8 +381,8 @@
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.12.0",
-    "hash": "sha256-+/p7jwNpB8kPe+YqYR0RCh7sI9gcG+n+sVXpQBj2Rc0="
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -421,8 +426,8 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.12.0",
-    "hash": "sha256-g59ntYgZlrIjzepT2cFoaUomPOPZw1SnxP8Lb6ovK0A="
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
@@ -431,8 +436,8 @@
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.12.0",
-    "hash": "sha256-aeHpahHkSJx5ccno2u6jGdo07qNLfqaB3+OEFTP9bpg="
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
@@ -531,8 +536,8 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
   },
   {
     "pname": "NUnit",
@@ -556,8 +561,8 @@
   },
   {
     "pname": "Openur.FFprobeStatic",
-    "version": "9.0.2.508",
-    "hash": "sha256-t0Wt2qnASgd8sL116Gl9qRW3TNTsB7mD6TAwvdTdEEE="
+    "version": "9.1.0.534",
+    "hash": "sha256-KmhTJlk3m3O/DzeNf9x6brDEWZ8ysblfMLeJCBYsdO4="
   },
   {
     "pname": "Openur.Mono.Unix",
@@ -606,8 +611,8 @@
   },
   {
     "pname": "SourceGear.sqlite3",
-    "version": "3.53.4",
-    "hash": "sha256-PrKw/AkB++CbeDloscGwAurHh4BT/kfTCed9ImgBDZo="
+    "version": "3.55.0",
+    "hash": "sha256-oHZGQ40lHgyoUwRiUYuwmhU6dbWnZgArF0PKRpIq2nc="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Annotations",
@@ -636,13 +641,13 @@
   },
   {
     "pname": "System.Data.SQLite",
-    "version": "2.0.4",
-    "hash": "sha256-XVqprPA1mcDt/OJd6bTRCzxAofLVUfSpHd28zOWKL1k="
+    "version": "2.0.5",
+    "hash": "sha256-nUqlFJqA0hX8LRvt+nk25ar/luy51VJw2cTWEJsNfJA="
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.15",
-    "hash": "sha256-hmUKTk6TacUjylZw/va6drSn8lzJr+gpH85Q5KIqBlE="
+    "version": "10.0.16",
+    "hash": "sha256-Me99QiKpK6wXWIvH+sR/nbMNMH+Caq4X5bBO6b8mamg="
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -671,8 +676,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.15",
-    "hash": "sha256-ctNJYS2jnSHuLuRd+89Fx9gJCMz6vVtk2lumHHG0amA="
+    "version": "10.0.16",
+    "hash": "sha256-FYReWMF2Zkjblj3RMLAjAmiH5bqiFLx731HSjjLzkwU="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -686,8 +691,8 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.15",
-    "hash": "sha256-Jde8zRFHwc0JCaLux9oNsNaDlT0XMHA8xR2pukQAr74="
+    "version": "10.0.16",
+    "hash": "sha256-2MTfe7g6CA59cJkQ6gGjsL8KkQVMFGCOqoy1ETlJRRE="
   },
   {
     "pname": "System.ValueTuple",
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 4b49584ac1fa..e5cc0990586e 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -21,7 +21,7 @@
   applyPatches,
 }:
 let
-  version = "5.0.0.2997";
+  version = "5.0.0.3190";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -29,12 +29,12 @@ let
       owner = "Sonarr";
       repo = "Sonarr";
       tag = "v${version}";
-      hash = "sha256-eKJcGCTqLNVxW1Ejk0D/4z0/Z6cSO6MRiqO51FA+HvU=";
+      hash = "sha256-d0Gt7PQC1K0fDGzDpAsm3gpCvye64zWxG5a0O7JywJ8=";
     };
     postPatch = ''
       mv src/NuGet.Config NuGet.Config
       substituteInPlace global.json \
-        --replace-fail '10.0.404' '10.0.403'
+        --replace-fail '10.0.405' '10.0.403'
     '';
     patches = lib.optionals (lib.versionOlder version "5.0") [
       # Prerequisite for .NET 8 patches, some commits
