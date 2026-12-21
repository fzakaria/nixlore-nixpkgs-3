From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] timblserver: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:36:50 +0000
Message-ID: <605500.patch.9faa69c44396@nixpkgs.nixlore.dev>
In-Reply-To: <605500@nixpkgs.nixlore.dev>
References: <605500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605500/commits/9faa69c4439695adb75d7d52c1c2cbdfca7e6df8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ti/timblserver/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timblserver/package.nix b/pkgs/by-name/ti/timblserver/package.nix
index 3f0ef7c9344f..ece8e4d8af34 100644
--- a/pkgs/by-name/ti/timblserver/package.nix
+++ b/pkgs/by-name/ti/timblserver/package.nix
@@ -26,16 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GNHPr8l+j1HNDyb6ZrfeBgd2kN5oUN6M9a8Gs+7v79w=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libtool
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
     icu
     libtar
-    libtool
-    autoconf-archive
     libxml2
     ticcutils
     timbl
