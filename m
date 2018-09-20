From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitAndTools.pass-git-helper: disabled check is unnecessary
Date: Thu, 20 Sep 2018 20:48:33 +0000
Message-ID: <47056.patch.dfea0aec1b9d@nixpkgs.nixlore.dev>
In-Reply-To: <47056@nixpkgs.nixlore.dev>
References: <47056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47056/commits/dfea0aec1b9d1e6de5252af82763d2325a7c4b52
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/pass-git-helper/default.nix                 | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
index ba8812159b05..d0d60b193437 100644
--- a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
@@ -1,11 +1,9 @@
-{ stdenv, buildPythonApplication, isPy3k, fetchFromGitHub, pyxdg }:
+{ stdenv, buildPythonApplication, fetchFromGitHub, pyxdg }:
 
 buildPythonApplication rec {
   pname   = "pass-git-helper";
   version = "0.4";
 
-  disabled = !isPy3k;
-
   src = fetchFromGitHub {
     owner  = "languitar";
     repo   = "pass-git-helper";
