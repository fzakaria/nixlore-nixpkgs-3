From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cowsql: 1.15.9 -> 1.15.10
Date: Wed, 30 Dec 2026 17:18:09 +0000
Message-ID: <609507.patch.8b60133936b6@nixpkgs.nixlore.dev>
In-Reply-To: <609507@nixpkgs.nixlore.dev>
References: <609507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609507/commits/8b60133936b636ed14fbc0a410b88f6dfbe6db63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cowsql/cowsql/compare/v1.15.9...v1.15.10

Changelog: https://github.com/cowsql/cowsql/releases/tag/v1.15.10
(cherry picked from commit 8447c0976f32664814129f0e9b71939077f15be5)
---
 pkgs/by-name/co/cowsql/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
index d524cd0a16db..b790312f6429 100644
--- a/pkgs/by-name/co/cowsql/package.nix
+++ b/pkgs/by-name/co/cowsql/package.nix
@@ -9,28 +9,19 @@
   sqlite,
   incus,
   nix-update-script,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cowsql";
-  version = "1.15.9";
+  version = "1.15.10";
 
   src = fetchFromGitHub {
     owner = "cowsql";
     repo = "cowsql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7djVcozWklI/0KhDC20df+H3YQbodUZaXBnQT4Ug8oI=";
+    hash = "sha256-sZ0r6KwVXJtfXuY3kP8ZrSDwm2A89dgJTxKuwar+gpM=";
   };
 
-  patches = [
-    # fix build w/ glibc-2.44
-    (fetchpatch {
-      url = "https://github.com/cowsql/cowsql/commit/7c4d73151969ead4f81077ae243d81396ce67988.patch";
-      hash = "sha256-aJkf3egKbF23KNC0feDkxh8gIEupsyDBY3PTKuT6lcQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
