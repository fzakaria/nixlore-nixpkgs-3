From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.python3-gnutls: 3.1.10 -> 3.1.14
Date: Mon, 21 Dec 2026 09:03:06 +0000
Message-ID: <605391.patch.652d896f9843@nixpkgs.nixlore.dev>
In-Reply-To: <605391@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391/commits/652d896f9843820d252aa50d6a2c1857005f7426
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-gnutls/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index 822be5223dce..0b248dadf068 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -11,9 +11,9 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python3-gnutls";
-  version = "3.1.10";
+  version = "3.1.14";
   pyproject = true;
 
   disabled = !isPy3k;
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-gnutls";
-    tag = "release-${version}";
-    hash = "sha256-AdFRF3ZlkkAoSm5rvf/09FSYIo7SsZ38sD2joOLyukA=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-2nHNpdzOw1eX7XCyCX4SkMaV3riRUp/EwRQkP9x9yvQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -65,4 +65,4 @@ buildPythonPackage rec {
 
     '';
   };
-}
+})
