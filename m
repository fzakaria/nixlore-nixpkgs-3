From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awsume: fix version in package metadata
Date: Sun, 27 Dec 2026 07:08:03 +0000
Message-ID: <607941.patch.72ea28bfbe66@nixpkgs.nixlore.dev>
In-Reply-To: <607941@nixpkgs.nixlore.dev>
References: <607941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607941/commits/72ea28bfbe6627dac6cbb575f9cd0989f6f56efa
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/trek10inc/awsume/pull/311.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/aw/awsume/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
index ae24b2983c6b..218412861252 100644
--- a/pkgs/by-name/aw/awsume/package.nix
+++ b/pkgs/by-name/aw/awsume/package.nix
@@ -31,6 +31,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   postPatch = ''
+    # https://github.com/trek10inc/awsume/pull/311
+    substituteInPlace awsume/__data__.py --replace-fail "version = '4.5.6'" "version = '${finalAttrs.version}'"
     patchShebangs shell_scripts
     substituteInPlace shell_scripts/{awsume,awsume.fish} --replace-fail "awsumepy" "$out/bin/awsumepy"
     substituteInPlace awsume/configure/autocomplete.py --replace-fail "awsume-autocomplete" "$out/bin/awsume-autocomplete"
