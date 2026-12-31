From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314.pkgs.python.doc: fix build
Date: Thu, 31 Dec 2026 09:47:26 +0000
Message-ID: <609762.patch.821c98069bbf@nixpkgs.nixlore.dev>
In-Reply-To: <609762@nixpkgs.nixlore.dev>
References: <609762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609762/commits/821c98069bbf0f185e1db4017a330eac4a9c5195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the workaround suggested in
https://github.com/NixOS/nixpkgs/issues/607229 to unbreak the build.

Only causes hash changes for python3.pkgs.python.docs, not other python
versions.

(cherry picked from commit 12ac6567e2f560b92811cf77a88b0ba1dd3b1688)
---
 pkgs/development/interpreters/python/cpython/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 218fabb9f16b..d412851117f2 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -840,6 +840,9 @@ stdenv.mkDerivation (finalAttrs: {
         python-docs-theme
       ];
 
+      # Workaround for https://github.com/NixOS/nixpkgs/issues/607229
+      preBuildSphinx = if (passthru.pythonAtLeast "3.14") then "ln -s Doc/tools tools" else null;
+
       strictDeps = true;
       __structuredAttrs = true;
     };
