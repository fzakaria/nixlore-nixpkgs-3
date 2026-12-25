From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.discogs-client: fix pname
Date: Fri, 25 Dec 2026 18:20:56 +0000
Message-ID: <607330.patch.fc0762c1410d@nixpkgs.nixlore.dev>
In-Reply-To: <607330@nixpkgs.nixlore.dev>
References: <607330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607330/commits/fc0762c1410d0685551726870dd4cd5889f17bd4
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure in pythonMetadataCheckPhase
---
 pkgs/development/python-modules/discogs-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/discogs-client/default.nix b/pkgs/development/python-modules/discogs-client/default.nix
index eb175773906a..6a40ff0d9ee7 100644
--- a/pkgs/development/python-modules/discogs-client/default.nix
+++ b/pkgs/development/python-modules/discogs-client/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "discogs-client";
+  pname = "python3-discogs-client";
   version = "2.10";
   format = "setuptools";
 
