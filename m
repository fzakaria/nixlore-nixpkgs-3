From: "Adam Boseley" <adam.boseley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flex: disable tests when cross compiling
Date: Wed, 23 Dec 2015 11:23:07 +0000
Message-ID: <11898.patch.e3068d7309b7@nixpkgs.nixlore.dev>
In-Reply-To: <11898@nixpkgs.nixlore.dev>
References: <11898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11898/commits/e3068d7309b788a27534f038370133396c2b377d
X-GitHub-Login: aboseley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross compiling we can't run the test executables
on the build machine
---
 pkgs/development/tools/parsing/flex/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 57ce29f51753..dc25633005b6 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
   '';
 
   crossAttrs = {
+
+    # disable tests which can't run on build machine
+    postPatch = ''
+      substituteInPlace Makefile.in --replace "tests" " ";
+    '';
+
     preConfigure = ''
       export ac_cv_func_malloc_0_nonnull=yes
       export ac_cv_func_realloc_0_nonnull=yes
