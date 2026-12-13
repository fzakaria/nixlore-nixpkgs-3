From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nelua: use lua55Packages.luacheck
Date: Sun, 13 Dec 2026 22:31:15 +0000
Message-ID: <602095.patch.c243abf9ae5f@nixpkgs.nixlore.dev>
In-Reply-To: <602095@nixpkgs.nixlore.dev>
References: <602095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602095/commits/c243abf9ae5f78cb4720779639530008e91af7b0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213223115.H_yfVxmACK5mgijWxos3ISglBpWEycYIxd__Kc2hDr4@z>

luacheck only runs in `make check` as a static linter (nelua builds
its own bundled Lua), and it now starts on Lua 5.5, so the Lua 5.2
pin is no longer needed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/nelua/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
index a9e251d0dbc2..4bb2f1777ed6 100644
--- a/pkgs/by-name/ne/nelua/package.nix
+++ b/pkgs/by-name/ne/nelua/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua52Packages,
+  lua55Packages,
   unstableGitUpdater,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  nativeCheckInputs = [ lua52Packages.luacheck ];
+  nativeCheckInputs = [ lua55Packages.luacheck ];
 
   doCheck = true;
 
