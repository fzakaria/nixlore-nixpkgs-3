From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depthcharge-tools: change source to upstream, update to 0.8.0
Date: Wed, 16 Dec 2026 16:50:22 +0000
Message-ID: <603267.patch.fafc8331eeca@nixpkgs.nixlore.dev>
In-Reply-To: <603267@nixpkgs.nixlore.dev>
References: <603267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603267/commits/fafc8331eecaeeefb61a109a36b1be1b5f3cac8c
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthcharge-tools/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
index fce03b00a3db..d46740fb9865 100644
--- a/pkgs/by-name/de/depthcharge-tools/package.nix
+++ b/pkgs/by-name/de/depthcharge-tools/package.nix
@@ -1,7 +1,7 @@
 {
   bzip2,
   dtc,
-  fetchFromGitLab,
+  fetchFromGitHub,
   gzip,
   lib,
   lz4,
@@ -15,13 +15,12 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "depthcharge-tools";
-  version = "0.7.1";
-  src = fetchFromGitLab {
-    domain = "gitlab.nura.eco";
-    owner = "nura";
+  version = "0.8.0";
+  src = fetchFromGitHub {
+    owner = "alpernebbi";
     repo = "depthcharge-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kwtl/hUZ57quVQRSHLWHCzSuUmhH/uOfoGkcvqvF8rQ=";
+    hash = "sha256-EvcXcB+/3iP6CkL/3X+dNQKos9sGpAT1r6N41infOTc=";
   };
 
   pyproject = true;
