From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] jmeter: use gradle_8
Date: Sun, 30 Aug 2026 20:45:37 +0000
Message-ID: <558158.patch.4f7ab8e3071d@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/4f7ab8e3071d9c194be236c66ceca16c01042e3d
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmeter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
index e9f8fe19e9a4..410d6ff8d4a2 100644
--- a/pkgs/by-name/jm/jmeter/package.nix
+++ b/pkgs/by-name/jm/jmeter/package.nix
@@ -3,14 +3,17 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  gradle,
+  gradle_8,
   jdk17,
   jre,
   makeWrapper,
   coreutils,
   gitMinimal,
 }:
-
+let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jmeter";
   version = "5.6.3";
