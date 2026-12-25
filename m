From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314.pkgs.python.doc: fix build
Date: Fri, 25 Dec 2026 16:05:36 +0000
Message-ID: <607275.patch.d70bcc582e53@nixpkgs.nixlore.dev>
In-Reply-To: <607275@nixpkgs.nixlore.dev>
References: <607275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607275/commits/d70bcc582e530dbce879d4e5a32a0b510d499b64
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the workaround suggested in
https://github.com/NixOS/nixpkgs/issues/607229 to unbreak the build.

Only causes hash changes for python3.pkgs.python.docs, not other python
versions.
---
 pkgs/development/interpreters/python/cpython/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 3ddd9f6c484c..0d38346de878 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -841,6 +841,9 @@ stdenv.mkDerivation (finalAttrs: {
         python-docs-theme
       ];
 
+      # Workaround for https://github.com/NixOS/nixpkgs/issues/607229
+      preBuildSphinx = if pythonVersion == "3.14" then "ln -s Doc/tools tools" else null;
+
       strictDeps = true;
       __structuredAttrs = true;
     };
