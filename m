From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: 2.8.0 -> 2.9.1
Date: Sat, 19 Dec 2026 09:41:31 +0000
Message-ID: <604583.patch.ec6b285a0cd8@nixpkgs.nixlore.dev>
In-Reply-To: <604583@nixpkgs.nixlore.dev>
References: <604583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604583/commits/ec6b285a0cd86a171abc480d1d9a414b2bc8dfa3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-vikunja/vikunja/compare/v2.8.0...v2.9.1

Changelog: https://github.com/go-vikunja/vikunja/blob/v2.9.1/CHANGELOG.md
(cherry picked from commit fdfcf4c53f0be70599d0c9a5a9fd4cd482db7776)
---
 pkgs/by-name/vi/vikunja/desktop.nix  | 2 +-
 pkgs/by-name/vi/vikunja/frontend.nix | 2 +-
 pkgs/by-name/vi/vikunja/package.nix  | 6 +++---
 pkgs/by-name/vi/vikunja/veans.nix    | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/desktop.nix b/pkgs/by-name/vi/vikunja/desktop.nix
index 6c2e1aae0f0e..5bf4bfebb89f 100644
--- a/pkgs/by-name/vi/vikunja/desktop.nix
+++ b/pkgs/by-name/vi/vikunja/desktop.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-ULETUJKnz4y13hic+YD0SX6/gUT2WOseZkQGIKYwLJY=";
+    hash = "sha256-8TmJj0X9Lmz10fAj0WrRTvHxK5xM1gOq5sOMgKXzGtM=";
   };
 
   env = {
diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
index 95fc11ada67c..00c683f48853 100644
--- a/pkgs/by-name/vi/vikunja/frontend.nix
+++ b/pkgs/by-name/vi/vikunja/frontend.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-8Z1kV1sbrAYFVHSb6d4iB6gzPsxk7IDROeYMN9Mjueo=";
+    hash = "sha256-SeO7YIBlEzqInT+tBoz7l+gEwrXYiMrptkQg34Ql3Aw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 4c502a27bffb..8b117b532ed6 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -27,7 +27,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "vikunja";
-  version = "2.8.0";
+  version = "2.9.1";
 
   __structuredAttrs = true;
 
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tDroq5hpRd9f3TLvchPtOzEqa5SbpVR39j5A+vT6KRA=";
+    hash = "sha256-UHPzIWt6jVRmFvmKylc9VlPBaMZKz/t2LqirC1CJwOw=";
   };
 
   nativeBuildInputs =
@@ -56,7 +56,7 @@ buildGoModule (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-  vendorHash = "sha256-MSYOufpQKQ96LqjSLOAOHq6Xlrx8gfYTZ9PhEEFyu0U=";
+  vendorHash = "sha256-a9iG6Ge1vhq3lvc9JdA0Bg/uHo4wnVtStctALlV83mg=";
 
   frontend = callPackage ./frontend.nix {
     inherit (finalAttrs) src version;
diff --git a/pkgs/by-name/vi/vikunja/veans.nix b/pkgs/by-name/vi/vikunja/veans.nix
index 74fd2700886c..04173ce21042 100644
--- a/pkgs/by-name/vi/vikunja/veans.nix
+++ b/pkgs/by-name/vi/vikunja/veans.nix
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
 
   modRoot = "veans";
 
-  vendorHash = "sha256-cCRPfJDZXIlufMg3SkqtI7Hb5Dphu2Eofxuls3eSS+Q=";
+  vendorHash = "sha256-1MUqQXOku1yxski6M3snw4qu7piVHUfm8j6XaJXqmvY=";
 
   env.CGO_ENABLED = 0;
 
