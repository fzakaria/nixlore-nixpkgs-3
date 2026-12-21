From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mergerfs-tools: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:33:43 +0000
Message-ID: <605498.patch.9099b1cd4859@nixpkgs.nixlore.dev>
In-Reply-To: <605498@nixpkgs.nixlore.dev>
References: <605498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605498/commits/9099b1cd48597be51a1b9c3b3edd235719eb4419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/me/mergerfs-tools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mergerfs-tools/package.nix b/pkgs/by-name/me/mergerfs-tools/package.nix
index a466c79f6264..7abe74238e70 100644
--- a/pkgs/by-name/me/mergerfs-tools/package.nix
+++ b/pkgs/by-name/me/mergerfs-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   coreutils,
   makeWrapper,
   rsync,
@@ -19,8 +20,14 @@ stdenv.mkDerivation {
     hash = "sha256-9sn2ziIjes2squSGbjjXVch2zDFjQruWB4282p4jWcY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
+  buildInputs = [
+    bashNonInteractive # Shebang of mergerfs.mktrash
+    python3
+  ];
 
   makeFlags = [
     "INSTALL=${coreutils}/bin/install"
