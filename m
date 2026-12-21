From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lxtask: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:26 +0000
Message-ID: <605494.patch.1fb9c00c95fc@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/1fb9c00c95fc653c7048cbc44d5e65cf19edb3e6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/lx/lxtask/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lx/lxtask/package.nix b/pkgs/by-name/lx/lxtask/package.nix
index 4f83726c5b43..788eac336dd8 100644
--- a/pkgs/by-name/lx/lxtask/package.nix
+++ b/pkgs/by-name/lx/lxtask/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  glib,
   gtk3,
   intltool,
   libintl,
@@ -21,8 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BI50jV/17jGX91rcmg98+gkoy35oNpdSSaVDLyagbIc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    glib # AM_GLIB_GNU_GETTEXT
     intltool
     pkg-config
   ];
