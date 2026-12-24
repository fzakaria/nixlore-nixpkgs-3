From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] jackett: 0.25.143 -> 0.25.257
Date: Thu, 24 Dec 2026 09:42:06 +0000
Message-ID: <606832.patch.80a828bb56f1@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/80a828bb56f1950eb9ea75a436b762508d20dc2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094206.dvtlRvTjQILZPju8KQMfR9Hb_nqpzzXQk3PJ9pDIbvY@z>

(cherry picked from commit aef4647e18cb2b96dfd5e8f7296aa32c3cbe691e)
---
 pkgs/by-name/ja/jackett/deps.json   | 13 +++++++++----
 pkgs/by-name/ja/jackett/package.nix |  4 ++--
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index 9ee5aa31ac75..dbec87ec35c8 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -46,8 +46,8 @@
   },
   {
     "pname": "FlareSolverrSharp",
-    "version": "4.0.0",
-    "hash": "sha256-R/9XS7xO9vpyCS0j/dAsZzv0POzVL33662xwD/jN2HE="
+    "version": "5.0.4",
+    "hash": "sha256-DmctkQciRdEJwn1WWYSM+MEh6DpR2Sa6MOuD9HQi/WY="
   },
   {
     "pname": "FluentAssertions",
@@ -489,6 +489,11 @@
     "version": "4.6.3",
     "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
+  {
+    "pname": "System.Net.Http.Json",
+    "version": "10.0.16",
+    "hash": "sha256-ecmy3s9L5w6JrdmlUdz3cmBXn8DQSHIYRvllyv/Qnto="
+  },
   {
     "pname": "System.Numerics.Vectors",
     "version": "4.4.0",
@@ -601,7 +606,7 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.1",
-    "hash": "sha256-3FK+akojVJd2BmFX3X7ZJqmFp5MlcUtt/QVHRSZcROo="
+    "version": "18.1.2",
+    "hash": "sha256-lurr95Z1uKE+bErdheH6HjJ62ulQrO7cwAj9RtcNM88="
   }
 ]
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 19be2c5046a3..63cfcb2486e1 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.25.143";
+  version = "0.25.257";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-661A28XeiFI8/myyQ/rb5+CWI8m2moI9oBkj7naesCM=";
+    hash = "sha256-iILCPrLcIC7cmBpazxf1EaSc13UPN9i07J9MhCmeSSQ=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
