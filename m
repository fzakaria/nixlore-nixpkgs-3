From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prjxray: backport the bitread use-after-free fix
Date: Fri, 20 Nov 2026 00:56:26 +0000
Message-ID: <590687.patch.600c9dc578b7@nixpkgs.nixlore.dev>
In-Reply-To: <590687@nixpkgs.nixlore.dev>
References: <590687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590687/commits/600c9dc578b7b4a61cca922e616c1e709c7ced4f
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitread, and so bit2fasm, crashed on every bitstream: the input was
unmapped before it was parsed.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 pkgs/by-name/pr/prjxray/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/prjxray/package.nix b/pkgs/by-name/pr/prjxray/package.nix
index 3a1d743dd2d0..a137b01e8543 100644
--- a/pkgs/by-name/pr/prjxray/package.nix
+++ b/pkgs/by-name/pr/prjxray/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   python3Packages,
 }:
@@ -19,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KrPYNm8ooh49WGiJOqZD1dYgptUYNRP/jKU9C4gvgiw=";
   };
 
+  patches = [
+    # bitread used the bitstream after unmapping it and crashed on every input.
+    (fetchpatch {
+      url = "https://github.com/openXC7/prjxray/commit/89cad4ca985af22411604a6a65ec8d2a5395afa2.patch";
+      hash = "sha256-e+IXqWdNzvYV0W9D4uiwz6u1yyPbFqw/JSassFrcbAU=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
