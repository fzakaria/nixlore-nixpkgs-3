From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python.pkgs.suds-jurko: use pytest_3
Date: Mon, 16 Jan 2017 15:43:16 +0000
Message-ID: <21930.patch.cfe9cc1f22a2@nixpkgs.nixlore.dev>
In-Reply-To: <21930@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930/commits/cfe9cc1f22a29f2491c8500e1df521ccd73a2811
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77ab98861cded2dc538bef782a6d098353b1b30d)
---
 pkgs/development/python-modules/suds-jurko/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/suds-jurko/default.nix b/pkgs/development/python-modules/suds-jurko/default.nix
index 5c04c5bd5d35..efb8383c8fdc 100644
--- a/pkgs/development/python-modules/suds-jurko/default.nix
+++ b/pkgs/development/python-modules/suds-jurko/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, pytest
+, pytest_3
 , isPyPy
 }:
 
@@ -16,9 +16,9 @@ buildPythonPackage rec {
     sha256 = "1s4radwf38kdh3jrn5acbidqlr66sx786fkwi0rgq61hn4n2bdqw";
   };
 
-  buildInputs = [ pytest ];
+  checkInputs = [ pytest_3 ];
 
-  preBuild = ''
+  postPatch = ''
     # fails
     substituteInPlace tests/test_transport_http.py \
       --replace "test_sending_unicode_data" "noop"
