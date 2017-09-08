From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mccabe: fix testing.
Date: Fri, 08 Sep 2017 22:05:49 +0000
Message-ID: <29136.patch.6485ed4b9ff7@nixpkgs.nixlore.dev>
In-Reply-To: <29136@nixpkgs.nixlore.dev>
References: <29136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29136/commits/6485ed4b9ff7f1ee4a0d299554746e06d50d24b3
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/28643
---
 pkgs/development/python-modules/mccabe/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mccabe/default.nix b/pkgs/development/python-modules/mccabe/default.nix
index 63625b3e3b4a..0ddd5852ed52 100644
--- a/pkgs/development/python-modules/mccabe/default.nix
+++ b/pkgs/development/python-modules/mccabe/default.nix
@@ -10,6 +10,10 @@ buildPythonPackage rec {
     sha256 = "07w3p1qm44hgxf3vvwz84kswpsx6s7kvaibzrsx5dzm0hli1i3fx";
   };
 
+  checkPhase = ''
+    py.test test_mccabe.py
+  '';
+
   buildInputs = [ pytest pytestrunner ];
 
   meta = with stdenv.lib; {
