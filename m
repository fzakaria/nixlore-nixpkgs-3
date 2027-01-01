From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sigstore-protobuf-specs: migrate to finalAttrs
Date: Fri, 01 Jan 2027 21:36:53 +0000
Message-ID: <610303.patch.bcc97133e1cb@nixpkgs.nixlore.dev>
In-Reply-To: <610303@nixpkgs.nixlore.dev>
References: <610303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610303/commits/bcc97133e1cbd1aadb26fb82a2094d345e942ccb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sigstore-protobuf-specs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
index 0989afe8ac96..0f31feda451b 100644
--- a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
+++ b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
@@ -7,20 +7,20 @@
   pydantic,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sigstore-protobuf-specs";
   version = "0.5.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "sigstore_protobuf_specs";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-oJYdfjYe38YdCp+ylVcG0T2p3rkoWCpZ2q40sIR3XJM=";
   };
 
-  nativeBuildInputs = [ flit-core_3 ];
+  build-system = [ flit-core_3 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     betterproto
     pydantic
   ];
@@ -38,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
