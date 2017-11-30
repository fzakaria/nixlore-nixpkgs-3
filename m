From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pythonPackages.quandl: comment on why gitihub and not pypi (3.2.1)
Date: Thu, 30 Nov 2017 13:03:27 +0000
Message-ID: <32202.patch.5551af487ff9@nixpkgs.nixlore.dev>
In-Reply-To: <32202@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202/commits/5551af487ff9581bedf3079ac6ac5ce8245b8572
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quandl/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
index 0184d25e31b0..e85e9c4e0f8c 100644
--- a/pkgs/development/python-modules/quandl/default.nix
+++ b/pkgs/development/python-modules/quandl/default.nix
@@ -8,18 +8,16 @@
   pyOpenSSL ? null, ndg-httpsclient ? null, pyasn1 ? null
 }:
 
-let
+buildPythonPackage rec {
+  pname = "quandl";
   version = "3.2.1";
   sha256 = "0vc0pzs2px9yaqkqcmd2m1b2bq1iils8fs0xbl0989hjq791a4jr";
 
-in buildPythonPackage rec {
-  pname = "quandl";
-  inherit version;
-
   patches = [ ./allow-requests-v2.18.patch ];
 
+  # Tests do not work with fetchPypi
   src = fetchFromGitHub {
-    owner = "quandl";
+    owner = pname;
     repo = "quandl-python";
     rev = "refs/tags/v${version}";
     inherit sha256;
