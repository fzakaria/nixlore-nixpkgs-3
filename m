From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-eval: convert to finalAttrs
Date: Fri, 23 Oct 2026 22:15:30 +0000
Message-ID: <578073.patch.93935cf55eb3@nixpkgs.nixlore.dev>
In-Reply-To: <578073@nixpkgs.nixlore.dev>
References: <578073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578073/commits/93935cf55eb3bf1b326eb57e325b67599304977e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alexmojaki/pure_eval/compare/v0.2.3...v0.2.4
---
 pkgs/development/python-modules/pure-eval/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pure-eval/default.nix b/pkgs/development/python-modules/pure-eval/default.nix
index e7bdc7580ca9..ae2b9b0fe88e 100644
--- a/pkgs/development/python-modules/pure-eval/default.nix
+++ b/pkgs/development/python-modules/pure-eval/default.nix
@@ -6,8 +6,7 @@
   toml,
   pytestCheckHook,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pure-eval";
   version = "0.2.4";
   format = "setuptools";
@@ -15,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "alexmojaki";
     repo = "pure_eval";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-F2IalcLbIXBSTd0YE7jIJFwXr5ViPQd16FyzrPLD04o=";
   };
 
@@ -33,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
