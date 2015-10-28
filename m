From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-packages markupsafe: 0.15 -> 0.23
Date: Wed, 28 Oct 2015 16:32:54 +0000
Message-ID: <10673.patch.90cf0541da13@nixpkgs.nixlore.dev>
In-Reply-To: <10673@nixpkgs.nixlore.dev>
References: <10673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10673/commits/90cf0541da13abcdbf6fecc0b02707def3a750fd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e5af2eb6be7..70cc9b4f389f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8461,11 +8461,12 @@ let
 
 
   markupsafe = buildPythonPackage rec {
-    name = "markupsafe-0.15";
+    name = "markupsafe-${version}";
+    version = "0.23";
 
     src = pkgs.fetchurl {
-      url = "http://pypi.python.org/packages/source/M/MarkupSafe/${name}.tar.gz";
-      md5 = "4e7c4d965fe5e033fa2d7bb7746bb186";
+      url = "http://pypi.python.org/packages/source/M/MarkupSafe/MarkupSafe-${version}.tar.gz";
+      sha256 = "a4ec1aff59b95a14b45eb2e23761a0179e98319da5a7eb76b56ea8cdc7b871c3";
     };
 
     meta = {
