From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guetzli: use fetchFromGitHub instead of fetchgit
Date: Thu, 15 Jun 2017 11:58:36 +0000
Message-ID: <26595.patch.089e80a5405a@nixpkgs.nixlore.dev>
In-Reply-To: <26595@nixpkgs.nixlore.dev>
References: <26595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26595/commits/089e80a5405ace9e492e4a3fed06d493d07c5fa2
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/guetzli/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/guetzli/default.nix b/pkgs/applications/graphics/guetzli/default.nix
index 8cb62d4c4495..c96ddc987954 100644
--- a/pkgs/applications/graphics/guetzli/default.nix
+++ b/pkgs/applications/graphics/guetzli/default.nix
@@ -1,11 +1,14 @@
-{ stdenv, libpng, fetchgit, pkgconfig }:
+{ stdenv, libpng, fetchFromGitHub, pkgconfig }:
+let
+  version = "1.0.1";
+in
 stdenv.mkDerivation {
-  name = "guetzli-1.0.1";
-  src = fetchgit {
-    url = "https://github.com/google/guetzli.git";
-    rev = "a0f47a297f802630f937a3091964838eaf3b87d8";
+  name = "guetzli-${version}";
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "guetzli";
+    rev = "v${version}";
     sha256 = "1wy9wfvyradp0aigfv8yijvj0dgb5kpq2yf2xki15f605jc1r5dm";
-    fetchSubmodules = true;
   };
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libpng ];
