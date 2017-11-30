From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pythonPackages.inflection: use fetchpypi, run tests (0.3.1)
Date: Thu, 30 Nov 2017 13:03:26 +0000
Message-ID: <32202.patch.fde83078469f@nixpkgs.nixlore.dev>
In-Reply-To: <32202@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202/commits/fde83078469f404e71a00635df841c7c3679bb76
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inflection/default.nix     | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/inflection/default.nix b/pkgs/development/python-modules/inflection/default.nix
index f4b7a1f0fc78..bccf49c56adf 100644
--- a/pkgs/development/python-modules/inflection/default.nix
+++ b/pkgs/development/python-modules/inflection/default.nix
@@ -1,21 +1,23 @@
-{ lib, fetchurl, buildPythonPackage, pytest } :
+{ lib, fetchPypi, buildPythonPackage, pytest } :
 
 buildPythonPackage rec {
-   version = "0.3.1";
-   name = "inflection-${version}";
+  pname = "inflection";
+  version = "0.3.1";
 
-   src = fetchurl {
-     url= "mirror://pypi/i/inflection/${name}.tar.gz";
-     sha256 = "1jhnxgnw8y3mbzjssixh6qkc7a3afc4fygajhqrqalnilyvpzshq";
-   };
+  src = fetchPypi {
+   inherit pname version;
+   sha256 = "1jhnxgnw8y3mbzjssixh6qkc7a3afc4fygajhqrqalnilyvpzshq";
+  };
 
-   propagatedBuildInputs = [ pytest ];
+  checkInputs = [ pytest ];
+  # Suppress overly verbose output if tests run successfully
+  checkPhase = ''pytest >/dev/null || pytest'';
 
-   meta = {
-     homepage = https://github.com/jpvanhal/inflection;
-     description = "A port of Ruby on Rails inflector to Python";
-     maintainers = with lib.maintainers; [ NikolaMandic ilya-kolpakov ];
-     license = lib.licenses.mit;
-   };
+  meta = {
+   homepage = https://github.com/jpvanhal/inflection;
+   description = "A port of Ruby on Rails inflector to Python";
+   maintainers = with lib.maintainers; [ NikolaMandic ilya-kolpakov ];
+   license = lib.licenses.mit;
+  };
 }
 
