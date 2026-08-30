From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] coulomb: use gradle_8
Date: Sun, 30 Aug 2026 20:45:30 +0000
Message-ID: <558158.patch.67b4cddb5c86@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/67b4cddb5c86d95b04eadff56c18770030b92ac1
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coulomb/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coulomb/package.nix b/pkgs/by-name/co/coulomb/package.nix
index 66705cdd84e2..f63a1fd34223 100644
--- a/pkgs/by-name/co/coulomb/package.nix
+++ b/pkgs/by-name/co/coulomb/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gradle,
+  gradle_8,
   jdk21_headless,
   fetchFromGitHub,
   stripJavaArchivesHook,
@@ -19,7 +19,10 @@
   adwaita-icon-theme,
   librsvg,
 }:
-
+let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coulomb";
   version = "0.6.1";
