From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] trimage: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:39:58 +0000
Message-ID: <605502.patch.7ec1d7a73d4c@nixpkgs.nixlore.dev>
In-Reply-To: <605502@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502/commits/7ec1d7a73d4c0ba0df5eb688da0f219440a07d6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/tr/trimage/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tr/trimage/package.nix b/pkgs/by-name/tr/trimage/package.nix
index 594930775a1c..de1427d20511 100644
--- a/pkgs/by-name/tr/trimage/package.nix
+++ b/pkgs/by-name/tr/trimage/package.nix
@@ -35,12 +35,18 @@ stdenv.mkDerivation {
     hash = "sha256-jdcGGTqr3f3Xnp6thYmASQYiZh9nagLUTmlFnJ5Hqmc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
     qt5.wrapQtAppsHook
   ];
 
+  # Qt platform plugins for the wrapper
+  buildInputs = [ qt5.qtbase ];
+
   dontWrapQtApps = true;
 
   installPhase = ''
