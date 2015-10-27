From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python qtconsole: 4.0.1 -> 4.0.3"
Date: Tue, 27 Oct 2015 10:24:16 +0000
Message-ID: <10643.patch.5d5a7d12a36d@nixpkgs.nixlore.dev>
In-Reply-To: <10643@nixpkgs.nixlore.dev>
References: <10643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10643/commits/5d5a7d12a36daaa656d9dd76d0f31a8a099fc869
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong version number.

This reverts commit 38d35c50f2da8af18422d124f6e13f025ec2687c.
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6968349b2b0..83597124596d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13086,12 +13086,12 @@ let
   };
 
   qtconsole = buildPythonPackage rec {
-    version = "4.0.3";
+    version = "4.0.1";
     name = "qtconsole-${version}";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/q/qtconsole/${name}.tar.gz";
-      sha256 = "555be6963a8f6431fbe1d424c7ffefee90824758058e4c9a2ab3aa045948eb85";
+      sha256 = "7d2cf976bb960df11f413709b5b5b809365c48426110e946d0c12117e6ced3a5";
     };
 
     buildInputs = with self; [] ++ optionals isPy27 [mock];
