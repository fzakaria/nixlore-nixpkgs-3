From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] gradle-dependency-tree-diff: use gradle_8
Date: Sun, 30 Aug 2026 20:45:34 +0000
Message-ID: <558158.patch.17aac4a70bd2@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/17aac4a70bd2b2fd3c6faf03362828d67917be4e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
index de985749a48c..6c76b14209d1 100644
--- a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
+++ b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
@@ -2,12 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gradle,
+  gradle_8,
   makeBinaryWrapper,
   jre_headless,
   zulu11,
   nix-update-script,
 }:
+let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gradle-dependency-tree-diff";
   version = "1.2.1";
