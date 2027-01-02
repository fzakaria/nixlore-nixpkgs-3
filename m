From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-terminal: 0.17.12 -> 0.18.1
Date: Sat, 02 Jan 2027 04:50:57 +0000
Message-ID: <610436.patch.4184fd7b479c@nixpkgs.nixlore.dev>
In-Reply-To: <610436@nixpkgs.nixlore.dev>
References: <610436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610436/commits/4184fd7b479c9a513962c085db5e45a197c843e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 6e58f68c6a71..2c91b5749897 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -23,12 +23,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.17.12";
+  version = "0.18.1";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-w+O4pMkWIw7kY+y6QVp9p/d3GECgWhYbaCMzmGbp1HQ=";
+    hash = "sha256-oaIywv66P/0r0JYlqbtWrAIEOmxB2fLc1rYnUbES3Qo=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -41,7 +41,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-FdV69VGyY8uV+beEMOOw2V9eVWRqGulUMg0TbsLSI48=";
+  vendorHash = "sha256-jOe3v9Q1WHyMK+KcK/4AIgWE4hkdIcS6dWBd/wa1vH0=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -171,7 +171,7 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-E6KQIzuREf63+PI8q76re1/PXG2Y0AxMop4/hovmzeY=";
+      hash = "sha256-jX4s1eB97hxSk9/wUOcHWhJ3eobiDfnB5MYssmoq/qk=";
     };
 
     nativeBuildInputs = [
