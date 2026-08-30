From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] java-hamcrest: use gradle_8
Date: Sun, 30 Aug 2026 20:45:21 +0000
Message-ID: <558158.patch.9722af13e2fd@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/9722af13e2fd18037041fab8bb1005e27d3740f3
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/java-hamcrest/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/java-hamcrest/package.nix b/pkgs/by-name/ja/java-hamcrest/package.nix
index ffb5e6969d47..b47f70a3b787 100644
--- a/pkgs/by-name/ja/java-hamcrest/package.nix
+++ b/pkgs/by-name/ja/java-hamcrest/package.nix
@@ -1,10 +1,14 @@
 {
   stdenvNoCC,
   fetchFromGitHub,
-  gradle,
+  gradle_8,
   jdk,
   lib,
 }:
+let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "java-hamcrest";
   version = "3.0";
