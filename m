From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tomboy-ng: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:00:29 +0000
Message-ID: <605555.patch.fd0c0ae1eb0d@nixpkgs.nixlore.dev>
In-Reply-To: <605555@nixpkgs.nixlore.dev>
References: <605555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605555/commits/fd0c0ae1eb0d770cfbb254cf5caec5d906ad1533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/to/tomboy-ng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index fd6acef4731e..b33caba49c03 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fpc,
+  gettext,
   lazarus-qt6,
   autoPatchelfHook,
 
@@ -32,8 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     name = "kcontrols";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     fpc
+    gettext
     lazarus-qt6
     qt6Packages.wrapQtAppsHook
   ]
