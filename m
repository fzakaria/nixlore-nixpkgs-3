From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] ramus: use gradle_8
Date: Sun, 30 Aug 2026 20:45:31 +0000
Message-ID: <558158.patch.1d20f08add8e@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/1d20f08add8ec6b3782a8875c981eb7719cdab03
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ramus/package.nix b/pkgs/by-name/ra/ramus/package.nix
index ec12c07c6e44..3df807710acf 100644
--- a/pkgs/by-name/ra/ramus/package.nix
+++ b/pkgs/by-name/ra/ramus/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gradle,
+  gradle_8,
   jre,
   makeWrapper,
   libx11,
@@ -10,6 +10,9 @@
   libGL,
 }:
 let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+
   self = stdenv.mkDerivation (finalAttrs: {
     pname = "ramus";
     version = "2.0.2";
