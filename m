From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gns3: 2.0.3 -> 2.1.0rc1
Date: Sat, 16 Sep 2017 00:02:37 +0000
Message-ID: <29445.patch.e205f411d06c@nixpkgs.nixlore.dev>
In-Reply-To: <29445@nixpkgs.nixlore.dev>
References: <29445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29445/commits/e205f411d06ce7147bec1ca0061c1833b4316559
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/server.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index ba379201da02..7d5d9433bf31 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -1,23 +1,26 @@
-{ stdenv, python34Packages, fetchFromGitHub }:
+{ stdenv, python3Packages, fetchFromGitHub }:
 
-python34Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "gns3-server";
-  version = "2.0.3";
-
-  broken = true;
+  version = "2.1.0rc1";
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1c7mzj1r2zh90a7vs3s17jakfp9s43b8nnj29rpamqxvl3qhbdy7";
+    sha256 = "181689fpjxq4hy2lyxk4zciqhgnhj5srvb4xsxdlbf68n89fj2zf";
   };
 
-  propagatedBuildInputs = with python34Packages; [
-    aiohttp jinja2 psutil zipstream aiohttp-cors raven jsonschema
+  propagatedBuildInputs = with python3Packages; [
+    aiohttp jinja2 psutil zipstream aiohttp-cors raven jsonschema yarl typing
+    prompt_toolkit
   ];
 
+  postPatch = ''
+    sed -i 's/yarl>=0.11,<0.12/yarl/g' requirements.txt
+  '';
+
   # Requires network access
   doCheck = false;
 
