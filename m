From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vimix-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:31 +0000
Message-ID: <605494.patch.c251d4dd6520@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/c251d4dd6520fdad20213b985b7ffee732db2bbd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/vi/vimix-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
index 73ec17473eae..2cca27ed6849 100644
--- a/pkgs/by-name/vi/vimix-icon-theme/package.nix
+++ b/pkgs/by-name/vi/vimix-icon-theme/package.nix
@@ -34,9 +34,13 @@ lib.checkListOfEnum "vimix-icon-theme: color variants"
       hash = "sha256-HNwEqp6G9nZDIJo9b6FD4d5NSXUx523enENM0NVwviA=";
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
