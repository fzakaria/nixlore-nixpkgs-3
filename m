From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sigstore-protobuf-specs: fix build
Date: Fri, 01 Jan 2027 21:36:52 +0000
Message-ID: <610303.patch.5ed493aedf8f@nixpkgs.nixlore.dev>
In-Reply-To: <610303@nixpkgs.nixlore.dev>
References: <610303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610303/commits/5ed493aedf8f1df46d409ea742f19bdff12b8ed1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101213652.y--L64aCuYZjJ_rjmi8aF6ErOqqQN8owzRjApAU-hp8@z>

---
 .../python-modules/sigstore-protobuf-specs/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
index 0193daf517f9..0989afe8ac96 100644
--- a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
+++ b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flit-core,
+  flit-core_3,
   fetchPypi,
   buildPythonPackage,
   betterproto,
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-oJYdfjYe38YdCp+ylVcG0T2p3rkoWCpZ2q40sIR3XJM=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [ flit-core_3 ];
 
   propagatedBuildInputs = [
     betterproto
