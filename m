From: "grace-lovelace" <123573024+grace-lovelace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcs2l: add vcsTools argument for the tools on vcs's PATH
Date: Mon, 14 Dec 2026 23:12:11 +0000
Message-ID: <602549.patch.4dcbaf5359be@nixpkgs.nixlore.dev>
In-Reply-To: <602549@nixpkgs.nixlore.dev>
References: <602549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602549/commits/4dcbaf5359beaa3689e0cb486d3dcb3a1dfbf5eb
X-GitHub-Login: grace-lovelace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/vc/vcs2l/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vc/vcs2l/package.nix b/pkgs/by-name/vc/vcs2l/package.nix
index 06158152bc62..af8b4ab4656e 100644
--- a/pkgs/by-name/vc/vcs2l/package.nix
+++ b/pkgs/by-name/vc/vcs2l/package.nix
@@ -6,6 +6,13 @@
   breezy,
   subversion,
   installShellFiles,
+  # The version control tools vcs puts on its PATH, one for each repository type it handles.
+  # Supported by vcs but not included by default: mercurial
+  vcsTools ? [
+    git
+    breezy
+    subversion
+  ],
 }:
 
 with python3Packages;
@@ -33,11 +40,7 @@ buildPythonApplication (finalAttrs: {
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath [
-      git
-      breezy
-      subversion
-    ])
+    (lib.makeBinPath vcsTools)
   ];
 
   doCheck = false; # requires network
