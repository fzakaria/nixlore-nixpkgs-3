From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.palace: modernize
Date: Tue, 29 Dec 2026 10:23:49 +0000
Message-ID: <608869.patch.a13c9b0fbef0@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/a13c9b0fbef0473b8f3f2366f526b800800d571f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102349.C28g68UDU46VV2NGmd9Nne9UZ_v-j6sSOVDWm3xgMfg@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/palace/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index accc9bf76a80..a9ef15d156d0 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -8,7 +8,7 @@
   alure2,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "palace";
   version = "0.2.5";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromSourcehut {
     owner = "~cnx";
     repo = "palace";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-kt0Wc3XRQrSug6k2gwH1WetUWWz8AmT+Nm+FTXwZFfw=";
   };
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  propagatedBuildInputs = [ alure2 ];
+  buildInputs = [ alure2 ];
 
   doCheck = false; # FIXME: tests need an audio device
 
@@ -50,4 +50,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.McSinyx ];
   };
-}
+})
