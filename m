From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] revert previous review addition
Date: Thu, 23 Apr 2020 00:09:14 +0000
Message-ID: <85827.patch.cf482d306200@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/cf482d3062008d8c6bffb4ba88571989a751f13e
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/deps.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index cb75c4c14c87..5ba7c47365ea 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -61,7 +61,6 @@ rec {
   oildev = python27Packages.buildPythonPackage rec {
     pname = "oildev-unstable";
     version = "2020-03-31";
-    disabled = !python27Packages.isPy27;
 
     src = fetchFromGitHub {
       owner = "oilshell";
