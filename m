From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] pakku: use gradle_8
Date: Sun, 30 Aug 2026 20:45:38 +0000
Message-ID: <558158.patch.2af9a684ec9e@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/2af9a684ec9e6a368572a9f243c3e68c880ae2cc
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pakku/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index fd14e03d28da..7f56c4987928 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -2,14 +2,16 @@
   jre,
   lib,
   stdenv,
-  gradle,
+  gradle_8,
   makeWrapper,
   fetchFromGitHub,
   versionCheckHook,
   installShellFiles,
   stripJavaArchivesHook,
 }:
-
+let
+  gradle = gradle_8;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pakku";
   version = "1.5.0";
