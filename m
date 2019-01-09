From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] populate nix store database in resource images
Date: Wed, 09 Jan 2019 07:45:25 +0000
Message-ID: <53691.patch.53cbd3300e50@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/53cbd3300e506d99ca5dd2c3417c2d0464f415ca
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../assets/resources/docker-image-resource/default.nix          | 2 +-
 .../concourse/assets/resources/git-resource/default.nix         | 2 +-
 .../assets/resources/github-release-resource/default.nix        | 2 +-
 .../assets/resources/registry-image-resource/default.nix        | 2 +-
 .../concourse/assets/resources/s3-resource/default.nix          | 2 +-
 .../concourse/assets/resources/time-resource/default.nix        | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
index 2a48052de2b0..af5b62dbc77a 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
@@ -71,7 +71,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "docker-image-resource";
       tag = "latest";
       contents = env;
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
index 5ce1033e4cd5..711c686807dd 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
@@ -43,7 +43,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "git-resource";
       tag = "latest";
       contents = env;
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
index ddc50fc93961..0e61f9041c1f 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
@@ -35,7 +35,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "github-release-resource";
       tag = "latest";
       contents = env;
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
index 23f4db22d0a0..51eafd6faa37 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
@@ -32,7 +32,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "registry-image-resource";
       tag = "latest";
       contents = env;
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
index add35c5ac634..f58e93c5a7a1 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
@@ -39,7 +39,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "s3-resource";
       tag = "latest";
       contents = env;
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
index 30a7c740a8c1..b7d7768d1825 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
@@ -37,7 +37,7 @@ let
   };
 
   image =
-    dockerTools.buildImage {
+    dockerTools.buildImageWithNixDb {
       name = "time-resource";
       tag = "latest";
       contents = env;
