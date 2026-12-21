From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] tela-circle-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:30 +0000
Message-ID: <605494.patch.6bd5144cc6ba@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/6bd5144cc6ba0103764b92aff4cda6f2797e8c57
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/te/tela-circle-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
index b3e52468d60d..09c60232ed37 100644
--- a/pkgs/by-name/te/tela-circle-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
@@ -45,9 +45,13 @@ lib.checkListOfEnum "tela-circle-icon-theme: color variants"
       hash = "sha256-0P4KLwrBPsLMaSdaq06dUe8E1qFoGLlMbWxZ89GebKE=";
     };
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       gtk3
       jdupes
+      hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
     ];
 
     propagatedBuildInputs = [
