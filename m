From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] enlightenment.terminology: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:43:04 +0000
Message-ID: <605503.patch.4b29144569f2@nixpkgs.nixlore.dev>
In-Reply-To: <605503@nixpkgs.nixlore.dev>
References: <605503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605503/commits/4b29144569f265d9b33e0d3db0d5e7b4ca6c80cd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/enlightenment/terminology/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/enlightenment/terminology/default.nix b/pkgs/desktops/enlightenment/terminology/default.nix
index 6ec1593517c0..79d3a9d5e9c2 100644
--- a/pkgs/desktops/enlightenment/terminology/default.nix
+++ b/pkgs/desktops/enlightenment/terminology/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -20,7 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-81QFcFGwXP+2meM4NqETXbHU7Yv5VPm1fcDpO8MHUU0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
