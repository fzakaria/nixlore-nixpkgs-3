From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lakefs: unpin nodejs version
Date: Mon, 21 Dec 2026 16:10:09 +0000
Message-ID: <605600.patch.18270f92f875@nixpkgs.nixlore.dev>
In-Reply-To: <605600@nixpkgs.nixlore.dev>
References: <605600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605600/commits/18270f92f875b0512a39876effa5454ede5a81ef
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lakefs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lakefs/package.nix b/pkgs/by-name/la/lakefs/package.nix
index ab7c59ac6019..2707f907eed6 100644
--- a/pkgs/by-name/la/lakefs/package.nix
+++ b/pkgs/by-name/la/lakefs/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
+  nodejs,
   installShellFiles,
   nix-update-script,
   versionCheckHook,
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
     sourceRoot = "${finalAttrs.src.name}/webui";
 
-    nodejs = nodejs_22;
+    nodejs = nodejs;
 
     npmDepsHash = "sha256-JdpxsFi6IXhnZ/xVlx78ZUMPwc5uRr9aFOn9ymM4rV4=";
 
