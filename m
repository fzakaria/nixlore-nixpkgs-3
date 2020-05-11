From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.matrix-nio: use matrix-nio as pname
Date: Mon, 11 May 2020 17:16:43 +0000
Message-ID: <87610.patch.8589af0a558b@nixpkgs.nixlore.dev>
In-Reply-To: <87610@nixpkgs.nixlore.dev>
References: <87610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87610/commits/8589af0a558b1e0eb030316260d9a46fa3cd0de9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the confusion of https://repology.org/project/python:nio/versions
and anyway nio just means that no io is performed directly, so the
matrix part of the name is important.
---
 pkgs/development/python-modules/matrix-nio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index ff4f6198aa5e..e8849cfecf08 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -19,7 +19,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "nio";
+  pname = "matrix-nio";
   version = "0.10.0";
 
   src = fetchFromGitHub {
