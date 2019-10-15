From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] graphql-core: 2.3.1 -> 3.1.0
Date: Tue, 15 Oct 2019 05:02:26 +0000
Message-ID: <71166.patch.115fbc39edf0@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166/commits/115fbc39edf01c69a7ed624419e78f8eca093c5d
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to upgrade rx (a Python library) from version 1.6 to version 3.0.
graphql-core version 2.3.1 requires rx version <2. This prevents me from
upgrading rx.

Upgrade graphql-core to the latest release, removing its dependency on
rx entirely.

Unfortunately, graphql-server-core (which depends on graphql-core) does
not have a release which works with this latest version of graphql-core.
Because graphql-server-core isn't used anywhere yet [1], disable the
package to unblock me upgrading rx.

[1] https://github.com/NixOS/nixpkgs/pull/80828#issuecomment-630508526
---
 .../python-modules/graphql-core/default.nix   | 25 +++----------------
 .../graphql-server-core/default.nix           |  3 +++
 2 files changed, 7 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 21cc58e67fcd..dee67d201f28 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -1,48 +1,31 @@
 { buildPythonPackage
 , fetchFromGitHub
+, isPy3k
 , lib
 
-, coveralls
-, promise
 , pytest
 , pytest-benchmark
-, pytest-mock
-, rx
-, six
 }:
 
 buildPythonPackage rec {
   pname = "graphql-core";
-  version = "2.3.1";
+  version = "3.1.0";
+  disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = pname;
     rev = "v${version}";
-    sha256 = "029jnwy6zbj4x7f3ffpn1gyx0w9ala9cj2g115g6aa7im3xd2jma";
+    sha256 = "058318j1c1g26bgm10sf89iqi6c0wvkwpk8v2fybs53zy062xlwx";
   };
 
-  propagatedBuildInputs = [
-    promise
-    rx
-    six
-  ];
-
   checkInputs = [
-    coveralls
     pytest
     pytest-benchmark
-    pytest-mock
   ];
 
   checkPhase = "pytest";
 
-  configurePhase = ''
-    substituteInPlace setup.py \
-      --replace 'pytest-mock==1.2' 'pytest-mock==1.13.0' \
-      --replace 'pytest-benchmark==3.0.0' 'pytest-benchmark==3.2.2'
-  '';
-
   meta = with lib; {
     description = "Port of graphql-js to Python";
     homepage = "https://github.com/graphql-python/graphql-core";
diff --git a/pkgs/development/python-modules/graphql-server-core/default.nix b/pkgs/development/python-modules/graphql-server-core/default.nix
index e12d71836f18..fbd30f4551ab 100644
--- a/pkgs/development/python-modules/graphql-server-core/default.nix
+++ b/pkgs/development/python-modules/graphql-server-core/default.nix
@@ -36,5 +36,8 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       kamadorueda
     ];
+    # Broken because no release of graphql-server-core
+    # supports graphql-core >=3.
+    broken = true;
   };
 }
