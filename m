From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gen-oath-safe: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:33:42 +0000
Message-ID: <605498.patch.a4e5a2b7a4da@nixpkgs.nixlore.dev>
In-Reply-To: <605498@nixpkgs.nixlore.dev>
References: <605498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605498/commits/a4e5a2b7a4da8b8fc1d49451c1995a27d4f9adf3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ge/gen-oath-safe/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ge/gen-oath-safe/package.nix b/pkgs/by-name/ge/gen-oath-safe/package.nix
index a3ad53cebc06..2b770a8363ce 100644
--- a/pkgs/by-name/ge/gen-oath-safe/package.nix
+++ b/pkgs/by-name/ge/gen-oath-safe/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   coreutils,
   fetchFromSourcehut,
   file,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-t/kh8pNPXvhXhZWJlFuH9aA9n5xUw+EsiJYe+ST4JKQ=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of gen-oath-safe
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase =
