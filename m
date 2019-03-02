From: "Jon Banafato" <jon@jonafato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.odfpy: fix build
Date: Sat, 02 Mar 2019 00:54:00 +0000
Message-ID: <56619.patch.4b795249232a@nixpkgs.nixlore.dev>
In-Reply-To: <56619@nixpkgs.nixlore.dev>
References: <56619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56619/commits/4b795249232af8b873df5539a9a207aa7d0cf94c
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 1.4.0, `odfpy` requires `defusedxml`. Details in the [version
bump] and [pull request].

[verion bump]: https://github.com/eea/odfpy/commit/85d8f403816c08e58fb43e2d9c9b26e624048b89
[pull request]: https://github.com/eea/odfpy/pull/81
---
 pkgs/development/python-modules/odfpy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/odfpy/default.nix b/pkgs/development/python-modules/odfpy/default.nix
index 1b732b66b38b..e46e38f9e307 100644
--- a/pkgs/development/python-modules/odfpy/default.nix
+++ b/pkgs/development/python-modules/odfpy/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , python
 , isPy27
+, defusedxml
 }:
 
 buildPythonPackage rec {
@@ -14,6 +15,8 @@ buildPythonPackage rec {
     sha256 = "596021f0519623ca8717331951c95e3b8d7b21e86edc7efe8cb650a0d0f59a2b";
   };
 
+  propagatedBuildInputs = [ defusedxml ];
+
   # Python 2.7 uses a different ordering for xml namespaces.
   # The testAttributeForeign test expects "ns44", but fails since it gets "ns43"
   checkPhase = " " + lib.optionalString (!isPy27) ''
