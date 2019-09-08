From: "Simon Chatterjee" <code@chatts.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.websocket: disable failing tests on darwin
Date: Sun, 08 Sep 2019 19:27:26 +0000
Message-ID: <68321.patch.ee96f91d2c28@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321/commits/ee96f91d2c28e177c6af7307aff5f6ed2be15f13
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockets/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 589a8089fcaa..9202d02ad5b9 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , pythonOlder
 , pytest
+, stdenv
 }:
 
 buildPythonPackage rec {
@@ -18,6 +19,9 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.3";
 
+  # Tests fail on Darwin with `OSError: AF_UNIX path too long`
+  doCheck = !stdenv.isDarwin;
+
   meta = with lib; {
     description = "WebSocket implementation in Python 3";
     homepage = "https://github.com/aaugustin/websockets";
