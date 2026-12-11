From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] nextpnr: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:32 +0000
Message-ID: <600851.patch.60bfff2ef5fe@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/60bfff2ef5feeb0826e02629639cb409637281fd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152332.Y0akEWgDOab023VdzglwSXQVEIGC5RlIQF99z4qZrDU@z>

---
 pkgs/by-name/ne/nextpnr/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 68258aeb0ad9..aa4295c6cd69 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -33,11 +33,6 @@
 }:
 
 let
-  boostPython = boost.override {
-    python = python3;
-    enablePython = true;
-  };
-
   prjbeyond_src = fetchFromGitHub {
     owner = "YosysHQ-GmbH";
     repo = "prjbeyond-db";
@@ -109,9 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boostPython
+    boost
     eigen
     python3Packages.apycula
+    python3Packages.boost
   ]
   ++ lib.optionals enableGui [
     qt6.qtbase
