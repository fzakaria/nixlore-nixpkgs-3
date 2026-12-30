From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librechat: 0.8.8 -> 0.8.9
Date: Wed, 30 Dec 2026 01:31:40 +0000
Message-ID: <609231.patch.5718a18104d1@nixpkgs.nixlore.dev>
In-Reply-To: <609231@nixpkgs.nixlore.dev>
References: <609231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609231/commits/5718a18104d19599b80815f5ac3b1dc0d11256bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://nixpkgs-update-logs.nixos.org/librechat/2026-12-10.log

(cherry picked from commit 46d4f767b2ae01c9b753587bd81ae32bbceff1ef)
---
 pkgs/by-name/li/librechat/0001-npm-pack.patch | 5 +++--
 pkgs/by-name/li/librechat/package.nix         | 6 +++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/librechat/0001-npm-pack.patch b/pkgs/by-name/li/librechat/0001-npm-pack.patch
index 3bb147622d70..89b4de56e5fb 100644
--- a/pkgs/by-name/li/librechat/0001-npm-pack.patch
+++ b/pkgs/by-name/li/librechat/0001-npm-pack.patch
@@ -2,7 +2,7 @@ diff --git a/package.json b/package.json
 index 2131951..91e4846 100644
 --- a/package.json
 +++ b/package.json
-@@ -114,5 +114,13 @@
+@@ -114,5 +114,14 @@
        "admin/",
        "packages/"
      ]
@@ -10,7 +10,8 @@ index 2131951..91e4846 100644
 +  "files": [
 +    "api",
 +    "client/dist",
-+    "packages"
++    "packages",
++    "vendor/code"
 +  ],
 +  "bin": {
 +    "librechat-server": "api/server/index.js"
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index 85cdc474f651..45081dff0b2e 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "librechat";
-  version = "0.8.8";
+  version = "0.8.9";
 
   src = fetchFromGitHub {
     owner = "LibreChat-AI";
     repo = "LibreChat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y3qxc7RgxLWBodK8KXSMh4ZI0qjkbj/b+8xutsbuEjs=";
+    hash = "sha256-39Q7q5cUwM991aF7ZAiydlYkbhH5x6pJxsPo9Be3Qwk=";
   };
 
   patches = [
@@ -34,7 +34,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-OZFR/tYVxIw9LrHnBNTakB5LLS9oTm1/wzEXSHTs5ls=";
+  npmDepsHash = "sha256-Xc/XLe5H0LGjKCNVviJsPcylPZpyj4a2kMyBCgQFXCI=";
 
   nativeBuildInputs = [
     pkg-config
