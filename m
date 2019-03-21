From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Revert "python-suds-jurko: disable the test suite"
Date: Thu, 21 Mar 2019 12:08:20 +0000
Message-ID: <58035.patch.56d9affaeabe@nixpkgs.nixlore.dev>
In-Reply-To: <58035@nixpkgs.nixlore.dev>
References: <58035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58035/commits/56d9affaeabe17dff46b8d6cf6f336c31d5ed046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c103b5b236019323ab0df03b7e5a45f86dc2542e.
---
 pkgs/development/python-modules/suds-jurko/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/suds-jurko/default.nix b/pkgs/development/python-modules/suds-jurko/default.nix
index 5459a39fc1f1..5c04c5bd5d35 100644
--- a/pkgs/development/python-modules/suds-jurko/default.nix
+++ b/pkgs/development/python-modules/suds-jurko/default.nix
@@ -18,7 +18,11 @@ buildPythonPackage rec {
 
   buildInputs = [ pytest ];
 
-  doCheck = false; # v0.6 is broken with recent pytest 4.x
+  preBuild = ''
+    # fails
+    substituteInPlace tests/test_transport_http.py \
+      --replace "test_sending_unicode_data" "noop"
+  '';
 
   meta = with stdenv.lib; {
     description = "Lightweight SOAP client (Jurko's fork)";
