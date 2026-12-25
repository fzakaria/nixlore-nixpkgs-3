From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] xfburn: 0.8.0 -> 0.8.1
Date: Fri, 25 Dec 2026 14:33:02 +0000
Message-ID: <607239.patch.640aac2ee4bf@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/640aac2ee4bf135fcbeb20e5bb57f559ef8d5db0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfburn/-/compare/xfburn-0.8.0...xfburn-0.8.1
---
 pkgs/by-name/xf/xfburn/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xf/xfburn/package.nix b/pkgs/by-name/xf/xfburn/package.nix
index c549e2114644..b48da2e566cb 100644
--- a/pkgs/by-name/xf/xfburn/package.nix
+++ b/pkgs/by-name/xf/xfburn/package.nix
@@ -2,9 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  docbook-xsl-nons,
   glib,
-  libxslt,
   meson,
   ninja,
   pkg-config,
@@ -22,22 +20,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfburn";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfburn";
     tag = "xfburn-${finalAttrs.version}";
-    hash = "sha256-10MjUxy1Ul6CVLdEWFnjppgsI4fAUWqkT2azJBzp0/Q=";
+    hash = "sha256-XS/hQAP47I7JEpzI72IviytElD2ABVmgFLN8jtrTdMI=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    docbook-xsl-nons
     glib # glib-genmarshal
-    libxslt # xsltproc
     meson
     ninja
     pkg-config
