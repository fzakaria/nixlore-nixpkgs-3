From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python gitdb: remove async input
Date: Wed, 25 Nov 2015 09:34:27 +0000
Message-ID: <11257.patch.f4fb1682bf0c@nixpkgs.nixlore.dev>
In-Reply-To: <11257@nixpkgs.nixlore.dev>
References: <11257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11257/commits/f4fb1682bf0c3d5b0cd6c8a0f724dd9d63622617
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

async is not a requirement anymore of gitdb.
With this change, it becomes possible to use GitPython with Python 3.
---
 pkgs/top-level/python-packages.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a64723bd1da..cfbe1f52bcea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4241,15 +4241,28 @@ let
 
   gitdb = buildPythonPackage rec {
     name = "gitdb-0.6.4";
-    meta.maintainers = with maintainers; [ mornfall ];
-    doCheck = false;
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/g/gitdb/${name}.tar.gz";
       sha256 = "0n4n2c7rxph9vs2l6xlafyda5x1mdr8xy16r9s3jwnh3pqkvrsx3";
     };
 
-    propagatedBuildInputs = with self; [ smmap async ];
+    buildInputs = with self; [ nose ];
+    propagatedBuildInputs = with self; [ smmap ];
+
+    checkPhase = ''
+      nosetests
+    '';
+
+    doCheck = false; # Bunch of tests fail because they need an actual git repo
+
+    meta = {
+      description = "Git Object Database";
+      maintainers = with maintainers; [ mornfall ];
+      homepage = https://github.com/gitpython-developers/gitdb;
+      license = licenses.bsd3;
+    };
+
   };
 
   GitPython = buildPythonPackage rec {
