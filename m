From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immichframe: 1.0.40.0 -> 1.0.41.0
Date: Mon, 28 Dec 2026 16:22:47 +0000
Message-ID: <608555.patch.31c8e31d3165@nixpkgs.nixlore.dev>
In-Reply-To: <608555@nixpkgs.nixlore.dev>
References: <608555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608555/commits/31c8e31d3165bb9f111d9779ee0514a5179780dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immichframe/deps.json   | 70 +++++++++++++++++++------
 pkgs/by-name/im/immichframe/package.nix |  4 +-
 2 files changed, 57 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/im/immichframe/deps.json b/pkgs/by-name/im/immichframe/deps.json
index bca61b27a759..009e10428fba 100644
--- a/pkgs/by-name/im/immichframe/deps.json
+++ b/pkgs/by-name/im/immichframe/deps.json
@@ -99,11 +99,6 @@
     "version": "10.0.15",
     "hash": "sha256-7HL4sYgqu4AXxzwz6ZvJfFjqujagsBwzrhJcKr9cQUY="
   },
-  {
-    "pname": "Microsoft.Extensions.ApiDescription.Client",
-    "version": "10.0.15",
-    "hash": "sha256-fODr2P5FYvWztor7hBYWm+NFcrM2yd6V23di7sthfYA="
-  },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
     "version": "10.0.0",
@@ -164,6 +159,11 @@
     "version": "6.0.0",
     "hash": "sha256-SZke0jNKIqJvvukdta+MgIlGsrP2EdPkkS8lfLg7Ju4="
   },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+  },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
     "version": "10.0.15",
@@ -229,11 +229,56 @@
     "version": "6.0.0",
     "hash": "sha256-AgvysszpQ11AiTBJFkvSy8JnwIWTj15Pfek7T7ThUc4="
   },
+  {
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+  },
+  {
+    "pname": "Microsoft.Kiota.Abstractions",
+    "version": "2.2.0",
+    "hash": "sha256-zpbIwvaJU1rNd5HEm0OudkZ0F2YnL1ZaRtgj6e0R1KY="
+  },
+  {
+    "pname": "Microsoft.Kiota.Bundle",
+    "version": "2.2.0",
+    "hash": "sha256-pYknS4TtsmGrtEelaf9dcB0d7cBDNZvPw+JeY12U8zI="
+  },
+  {
+    "pname": "Microsoft.Kiota.Http.HttpClientLibrary",
+    "version": "2.2.0",
+    "hash": "sha256-kq3yUuEzsdyy2I08j0YxBE0WtTO2LWhvA0Qh2pk78kU="
+  },
+  {
+    "pname": "Microsoft.Kiota.Serialization.Form",
+    "version": "2.2.0",
+    "hash": "sha256-SZ2nyZwiyHojZrMBag8C+jl9u1cz1Yre1gznMBZ1/gs="
+  },
+  {
+    "pname": "Microsoft.Kiota.Serialization.Json",
+    "version": "2.2.0",
+    "hash": "sha256-KXQqFL6n2TV4vvg5IbPu8ECWLpGafRoBdIOVzM3S1so="
+  },
+  {
+    "pname": "Microsoft.Kiota.Serialization.Multipart",
+    "version": "2.2.0",
+    "hash": "sha256-QvKCq6nEqxps146uhXki3Khdkfmg7v+beneo3R0vHHc="
+  },
+  {
+    "pname": "Microsoft.Kiota.Serialization.Text",
+    "version": "2.2.0",
+    "hash": "sha256-8s7wlonp3Ey+66jyngxqGIQ5DxsgxM63e1EGV+wuLV8="
+  },
   {
     "pname": "Microsoft.OpenApi",
     "version": "2.7.5",
     "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
   },
+  {
+    "pname": "Microsoft.OpenApi.Kiota",
+    "version": "1.40.0",
+    "hash": "sha256-8QyMek7d85XpUWUK30qokEMIT/Czg5N2VI8simTUi7k="
+  },
   {
     "pname": "Microsoft.VisualStudio.SolutionPersistence",
     "version": "1.0.52",
@@ -264,16 +309,6 @@
     "version": "3.2.0",
     "hash": "sha256-kt59MWEzmMFBgpw5tOPlcYwZKe74WkA9N5ggrLS3tUM="
   },
-  {
-    "pname": "NSwag.ApiDescription.Client",
-    "version": "14.6.3",
-    "hash": "sha256-razR+CaeTvCob8IaRkg9MKgfcChqAqjBa8At05V9lxQ="
-  },
-  {
-    "pname": "NSwag.MSBuild",
-    "version": "14.6.3",
-    "hash": "sha256-6hzKfptXAXCCs2nM1UuN4cSBzZxDVoFWvFt5ypOTDxw="
-  },
   {
     "pname": "OpenWeatherMap.API",
     "version": "2.1.2",
@@ -299,6 +334,11 @@
     "version": "2.1.13",
     "hash": "sha256-UT7yul0BwU0egDLZ0sosiYXffsfTUfDkCRdHYRSsH5w="
   },
+  {
+    "pname": "Std.UriTemplate",
+    "version": "2.0.13",
+    "hash": "sha256-vnULakHHvT/wxTHEhlmxbSkeogdYfnrigfrAE6EujR0="
+  },
   {
     "pname": "Swashbuckle.AspNetCore",
     "version": "10.3.1",
diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
index 2c1f56c5246e..b88889be34ea 100644
--- a/pkgs/by-name/im/immichframe/package.nix
+++ b/pkgs/by-name/im/immichframe/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "immichframe";
-  version = "1.0.40.0";
+  version = "1.0.41.0";
 
   src = fetchFromGitHub {
     owner = "immichFrame";
     repo = "immichFrame";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vPMRAa0ZcxR4jOT0zCTJHB6+PDpFnS6ngpyX5jz5Ce0=";
+    hash = "sha256-i/M/SQ2s8VTFV84Q1TLANpNmolce7M9EG0JzvW0LyE0=";
   };
 
   projectFile = "ImmichFrame.WebApi/ImmichFrame.WebApi.csproj";
