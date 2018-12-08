From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acme: add new deps on requests-toolbelt, pytest; fix
Date: Sat, 08 Dec 2018 02:31:54 +0000
Message-ID: <51690.patch.ea9853d79064@nixpkgs.nixlore.dev>
In-Reply-To: <51690@nixpkgs.nixlore.dev>
References: <51690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51690/commits/ea9853d790644f8bdf432dceb1f5cd2f58b62989
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acme/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
index 503c6f796591..b65f60745f25 100644
--- a/pkgs/development/python-modules/acme/default.nix
+++ b/pkgs/development/python-modules/acme/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , certbot
 , nose
+, pytest
 , cryptography
 , pyasn1
 , pyopenssl
@@ -8,6 +9,7 @@
 , josepy
 , pytz
 , requests
+, requests-toolbelt
 , six
 , werkzeug
 , mock
@@ -20,11 +22,11 @@ buildPythonPackage rec {
   pname = "acme";
 
   propagatedBuildInputs = [
-    cryptography pyasn1 pyopenssl pyRFC3339 pytz requests six werkzeug mock
-    ndg-httpsclient josepy
+    cryptography pyasn1 pyopenssl pyRFC3339 pytz requests requests-toolbelt six
+    werkzeug mock ndg-httpsclient josepy
   ];
 
-  checkInputs = [ nose ];
+  checkInputs = [ nose pytest ];
 
   postUnpack = "sourceRoot=\${sourceRoot}/acme";
 
