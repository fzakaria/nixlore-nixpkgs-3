From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim-remote: add meta section.
Date: Fri, 03 Feb 2017 22:01:06 +0000
Message-ID: <22417.patch.ee4f73263336@nixpkgs.nixlore.dev>
In-Reply-To: <22417@nixpkgs.nixlore.dev>
References: <22417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22417/commits/ee4f732633363cbe238683f836ca6e42049200f8
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add myself to maintainers; it's time to admit I'm not leaving
anytime soon ;)
---
 lib/maintainers.nix                                |  1 +
 pkgs/applications/editors/neovim/neovim-remote.nix | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 4672dc59d431..705327782017 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -138,6 +138,7 @@
   dtzWill = "Will Dietz <nix@wdtz.org>";
   e-user = "Alexander Kahl <nixos@sodosopa.io>";
   ebzzry = "Rommel Martinez <ebzzry@gmail.com>";
+  edanaher = "Evan Danaher <nixos@edanaher.net>";
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
   eduarrrd = "Eduard Bachmakov <e.bachmakov@gmail.com>";
   edwtjo = "Edward Tjörnhammar <ed@cflags.cc>";
diff --git a/pkgs/applications/editors/neovim/neovim-remote.nix b/pkgs/applications/editors/neovim/neovim-remote.nix
index 2ee269156bb4..487d9c842b8c 100644
--- a/pkgs/applications/editors/neovim/neovim-remote.nix
+++ b/pkgs/applications/editors/neovim/neovim-remote.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchFromGitHub, pythonPackages }:
 
+with stdenv.lib;
+
 pythonPackages.buildPythonPackage rec {
   name = "neovim-remote-${version}";
   version = "v1.4.0";
@@ -13,4 +15,12 @@ pythonPackages.buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ pythonPackages.neovim ];
+
+  meta = {
+    description = "A tool that helps controlling nvim processes from a terminal";
+    homepage = https://github.com/mhinz/neovim-remote/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ edanaher ];
+    platforms = platforms.unix;
+  };
 }
