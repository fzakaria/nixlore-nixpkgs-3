From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 15:17:45 +0000
Message-ID: <32602.patch.e7f31f143da5@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/e7f31f143da5cf7f7a507ad425e5684b459b6cd5
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-config/default.nix    | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
index de91a507f179..4e95c7fc33b7 100644
--- a/pkgs/development/python-modules/oslo-config/default.nix
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -1,21 +1,29 @@
-{ lib, buildPythonPackage, fetchPypi, pbr, six, netaddr, stevedore, mock,
-debtcollector, rfc3986, pyyaml, oslo-i18n }:
+{ lib, buildPythonPackage, fetchPypi
+, pbr, six, netaddr
+, stevedore, mock
+, debtcollector
+, rfc3986
+, pyyaml
+, oslo-i18n
+, bandit
+, reno
+, openstackdocstheme
+, sphinx
+, coverage
+, oslotest
+}:
 
 buildPythonPackage rec {
   pname = "oslo.config";
-  version = "4.13.2";
-  name = "${pname}-${version}";
+  version = "5.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "882e5f1dcc0e5b0d7af877b2df0e2692113c5975db8cbbbf0dd3d2b905aefc0b";
+    sha256 = "0c1wcw1j8cz2rb0ihqidvnb47r7yh9vzaafw5l18fqr452s6wp70";
   };
 
   propagatedBuildInputs = [ pbr six netaddr stevedore debtcollector rfc3986 pyyaml oslo-i18n ];
-  buildInputs = [ mock ];
-
-  # TODO: circular import on oslo-i18n
-  doCheck = false;
+  checkInputs = [ mock bandit reno openstackdocstheme sphinx coverage oslotest ];
 
   postPatch = ''
     substituteInPlace requirements.txt --replace "argparse" ""
