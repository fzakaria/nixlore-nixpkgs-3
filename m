From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wikiman: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:00:30 +0000
Message-ID: <605555.patch.72527a3ad0c4@nixpkgs.nixlore.dev>
In-Reply-To: <605555@nixpkgs.nixlore.dev>
References: <605555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605555/commits/72527a3ad0c4757cf59ebd84bc737fc3400d1101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/wi/wikiman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
index 4f7742b6e112..f9f42ef7e505 100644
--- a/pkgs/by-name/wi/wikiman/package.nix
+++ b/pkgs/by-name/wi/wikiman/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
 
+  bashNonInteractive,
   fzf,
   ripgrep,
   gawk,
@@ -26,8 +27,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [ ./fix-paths.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of the wrapped wikiman, the sources scripts and widget.bash
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   postInstall = ''
