From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] typography: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:51:01 +0000
Message-ID: <605549.patch.8fa87e77fd96@nixpkgs.nixlore.dev>
In-Reply-To: <605549@nixpkgs.nixlore.dev>
References: <605549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605549/commits/8fa87e77fd962ad4022b124486ebaf8caa0b6340
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ty/typography/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ty/typography/package.nix b/pkgs/by-name/ty/typography/package.nix
index cbfc3d1a6b06..5ceca91aaddf 100644
--- a/pkgs/by-name/ty/typography/package.nix
+++ b/pkgs/by-name/ty/typography/package.nix
@@ -2,6 +2,8 @@
   appstream,
   desktop-file-utils,
   fetchFromGitLab,
+  gettext,
+  gtk4,
   lib,
   libadwaita,
   meson,
@@ -24,9 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     forceFetchGit = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream
     desktop-file-utils
+    gettext
+    gtk4 # gtk4-update-icon-cache
     meson
     ninja
     pkg-config
