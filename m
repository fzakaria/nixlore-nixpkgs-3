From: "royneary" <christian@ulrich.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klaus: add markdown rendering support
Date: Tue, 06 Nov 2018 00:14:34 +0000
Message-ID: <49811.patch.26bd87dafe35@nixpkgs.nixlore.dev>
In-Reply-To: <49811@nixpkgs.nixlore.dev>
References: <49811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49811/commits/26bd87dafe357b8e7fdc2488ee5edf117933f46e
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/klaus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/klaus/default.nix b/pkgs/development/python-modules/klaus/default.nix
index 1629c55a439e..d407865d6b59 100644
--- a/pkgs/development/python-modules/klaus/default.nix
+++ b/pkgs/development/python-modules/klaus/default.nix
@@ -1,4 +1,4 @@
-{ lib, python, fetchFromGitHub }:
+{ lib, python, fetchFromGitHub, markdown }:
 
 python.pkgs.buildPythonPackage rec {
   pname = "klaus";
@@ -17,7 +17,7 @@ python.pkgs.buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = with python.pkgs; [
-    six flask pygments dulwich httpauth humanize
+    six flask pygments dulwich httpauth humanize markdown
   ];
 
   checkInputs = with python.pkgs; [
