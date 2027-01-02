From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-12-12 -> 0-unstable-2027-01-02
Date: Sat, 02 Jan 2027 10:46:56 +0000
Message-ID: <610507.patch.0a2a03ea8d8f@nixpkgs.nixlore.dev>
In-Reply-To: <610507@nixpkgs.nixlore.dev>
References: <610507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610507/commits/0a2a03ea8d8fcc84f1970d6939c0a4d2b94aacd0
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaxed the pyyaml pin since upstream now wants 6.0.5 and nixpkgs has 6.0.4.
---
 pkgs/by-name/se/searxng/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 47a31d515ed2..e934bfec8258 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -12,14 +12,14 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "searxng";
-  version = "0-unstable-2026-12-12";
+  version = "0-unstable-2027-01-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "searxng";
     repo = "searxng";
-    rev = "24d2ed53d4df3d2693700beae5c2db3a610e67e3";
-    hash = "sha256-UUCYq7VbEhBKBByWzTl1n3OXbsS208/0ciJ2taPylYM=";
+    rev = "010a6fd67591e78e3f5fa5c31dc0f55d44e81982";
+    hash = "sha256-FkRid/P2KeOhcvh2YnUe6l7pt8D4eVZA2kN2j9Gib7g=";
   };
 
   postPatch = ''
@@ -33,6 +33,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
       -e 's/msgspec==.*/msgspec/' \
       -e 's/pygments==.*/pygments/' \
       -e 's/python-dateutil==.*/python-dateutil/' \
+      -e 's/pyyaml==.*/pyyaml/' \
       -e 's/typer==.*/typer/'
 
     substituteInPlace requirements.txt \
