From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-buildpackage: fix pname for MetadataCheck
Date: Sun, 27 Dec 2026 17:14:30 +0000
Message-ID: <608132.patch.c7984f8d01b7@nixpkgs.nixlore.dev>
In-Reply-To: <608132@nixpkgs.nixlore.dev>
References: <608132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608132/commits/c7984f8d01b7581c953ea6ba5d9b778b37ecd11a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. #608011
---
 pkgs/by-name/gi/git-buildpackage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
index 59d5f5a07a16..e46a9e82e861 100644
--- a/pkgs/by-name/gi/git-buildpackage/package.nix
+++ b/pkgs/by-name/gi/git-buildpackage/package.nix
@@ -20,7 +20,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "git-buildpackage";
+  pname = "gbp";
   version = "0.9.43";
   pyproject = true;
 
