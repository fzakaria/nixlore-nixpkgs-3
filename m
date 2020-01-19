From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pycurl: Disable tests
Date: Sun, 19 Jan 2020 19:21:22 +0000
Message-ID: <78043.patch.21a4c292e64d@nixpkgs.nixlore.dev>
In-Reply-To: <78043@nixpkgs.nixlore.dev>
References: <78043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78043/commits/21a4c292e64d5174e54c25ddb8c862fae2c751bf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/77304
---
 pkgs/development/python-modules/pycurl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 153a6e0377db..dcc446c62538 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
     curl
   ];
 
+  # Tests are very flakey, occasionally failing
+  # See https://github.com/NixOS/nixpkgs/issues/77304
+  doCheck = false;
+
   checkInputs = [
     bottle
     pytest
