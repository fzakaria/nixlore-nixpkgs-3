From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.janus: disabled if python < 3.6
Date: Tue, 17 Sep 2019 12:20:14 +0000
Message-ID: <68957.patch.212973a057d4@nixpkgs.nixlore.dev>
In-Reply-To: <68957@nixpkgs.nixlore.dev>
References: <68957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68957/commits/212973a057d4c0c4c78bc7470ae4d608e5617bc6
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/janus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/janus/default.nix b/pkgs/development/python-modules/janus/default.nix
index ea82ec4f99bc..da0f43811f23 100644
--- a/pkgs/development/python-modules/janus/default.nix
+++ b/pkgs/development/python-modules/janus/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pytest }:
+{ lib, buildPythonPackage, fetchPypi, pytest, pythonOlder }:
 
 buildPythonPackage rec {
   pname = "janus";
@@ -9,7 +9,9 @@ buildPythonPackage rec {
     sha256 = "cfc221683160b91b35bae1917e2957b78dad10a2e634f4f8ed119ed72e2a88ef";
   };
 
- checkInputs = [ pytest ];
+  disabled = pythonOlder "3.6";
+
+  checkInputs = [ pytest ];
 
   meta = with lib; {
     description = "Mixed sync-async queue";
