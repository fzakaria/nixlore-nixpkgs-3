From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] smithy-language-server: use gradle_8
Date: Sun, 30 Aug 2026 20:45:29 +0000
Message-ID: <558158.patch.decfdb3fb4c4@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/decfdb3fb4c4bdc8ebb9c3b6025e53226c8f8e9a
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-language-server/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
index eb7a60b7be2a..ce03267859da 100644
--- a/pkgs/by-name/sm/smithy-language-server/package.nix
+++ b/pkgs/by-name/sm/smithy-language-server/package.nix
@@ -4,9 +4,13 @@
   fetchFromGitHub,
   makeWrapper,
   jre,
-  gradle,
+  gradle_8,
   runCommand,
 }:
+let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-language-server";
   version = "0.9.0";
