From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.reprshed: switch to finalAttrs
Date: Mon, 28 Dec 2026 19:53:18 +0000
Message-ID: <608632.patch.35591bb6a8f5@nixpkgs.nixlore.dev>
In-Reply-To: <608632@nixpkgs.nixlore.dev>
References: <608632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608632/commits/35591bb6a8f556bce40d4f30882f2c201c45d8b5
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reprshed/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reprshed/default.nix b/pkgs/development/python-modules/reprshed/default.nix
index ade093fcf3b1..e16705823270 100644
--- a/pkgs/development/python-modules/reprshed/default.nix
+++ b/pkgs/development/python-modules/reprshed/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "reprshed";
   version = "1.0.6";
   format = "setuptools";
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mentalisttraceur";
     repo = "python-reprshed";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-XfmiewI74eDLKTAU6Ed76QXfJYMRb+idRACl6CW07ME=";
   };
 
@@ -24,4 +24,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ netali ];
   };
-}
+})
