From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Run unit tests with py.test
Date: Sun, 24 Jun 2018 16:16:26 +0000
Message-ID: <42530.patch.375626b60f10@nixpkgs.nixlore.dev>
In-Reply-To: <42530@nixpkgs.nixlore.dev>
References: <42530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42530/commits/375626b60f10fd3d3c4983d97daeb3c6e6e4a4bd
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plaid-python/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index 41597fe042db..3676c676cc60 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, requests }:
+{ lib, buildPythonPackage, fetchPypi, requests, pytest }:
 
 buildPythonPackage rec {
   version = "2.3.0";
@@ -9,8 +9,9 @@ buildPythonPackage rec {
     sha256 = "0kp0crzjginmga6qvwwppar5b2pbdvwryf6vdpxgx7kkwzv33w97";
   };
 
-  # Upstream has tests in a makefile, but they're not configured to run in setup.py
-  doCheck = false;
+  checkInputs = [ pytest ];
+  # Integration tests require API keys and internet access
+  checkPhase = "py.test -rxs ./tests/unit";
 
   propagatedBuildInputs = [ requests ];
 
