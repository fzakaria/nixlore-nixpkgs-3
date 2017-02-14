From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Fix lesscpy build
Date: Tue, 14 Feb 2017 12:27:29 +0000
Message-ID: <22789.patch.de7a999ff527@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789/commits/de7a999ff5271c664bf0b93d0dcd0fc09405ee9e
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lesscpy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/lesscpy/default.nix b/pkgs/development/compilers/lesscpy/default.nix
index ebb95398b283..8adb6463ed9d 100644
--- a/pkgs/development/compilers/lesscpy/default.nix
+++ b/pkgs/development/compilers/lesscpy/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, buildPythonApplication, fetchPypi, pytest, ply, six }:
+{ stdenv, pythonPackages }:
+
+with pythonPackages;
 
 buildPythonApplication rec {
   pname   = "lesscpy";
