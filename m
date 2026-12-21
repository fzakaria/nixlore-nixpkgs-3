From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] palette: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:50:58 +0000
Message-ID: <605549.patch.739ae87e1cc5@nixpkgs.nixlore.dev>
In-Reply-To: <605549@nixpkgs.nixlore.dev>
References: <605549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605549/commits/739ae87e1cc5f87870bfdac3a2435cb5700b3a03
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/palette/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/palette/package.nix b/pkgs/by-name/pa/palette/package.nix
index d6596b8a0dbe..29927747bc6d 100644
--- a/pkgs/by-name/pa/palette/package.nix
+++ b/pkgs/by-name/pa/palette/package.nix
@@ -2,6 +2,8 @@
   appstream,
   desktop-file-utils,
   fetchFromGitLab,
+  gettext,
+  gtk4,
   lib,
   libadwaita,
   meson,
@@ -25,9 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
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
