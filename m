From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrmvtransport: pin to flit-core 3.x
Date: Thu, 24 Dec 2026 11:51:02 +0000
Message-ID: <606870.patch.c65975e03eec@nixpkgs.nixlore.dev>
In-Reply-To: <606870@nixpkgs.nixlore.dev>
References: <606870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606870/commits/c65975e03eecff87d960eb521323d9b64a9b86b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrmvtransport/default.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyrmvtransport/default.nix b/pkgs/development/python-modules/pyrmvtransport/default.nix
index 45d2ac0b6fe6..64fd32020dcd 100644
--- a/pkgs/development/python-modules/pyrmvtransport/default.nix
+++ b/pkgs/development/python-modules/pyrmvtransport/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  flit,
+  flit-core_3,
   async-timeout,
   lxml,
   httpx,
@@ -24,9 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-nFxGEyO+wyRzPayjjv8WNIJ+XIWbVn0dyyjQKHiyr40=";
   };
 
-  nativeBuildInputs = [ flit ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"flit"' "'flit-core<4'" \
+      --replace-fail "flit.buildapi" "flit_core.buildapi"
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [ flit-core_3 ];
+
+  dependencies = [
     async-timeout
     httpx
     lxml
