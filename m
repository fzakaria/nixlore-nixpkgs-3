From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.sanic-resting: 0.8.2 -> 22.3.0
Date: Tue, 09 Apr 2019 13:34:32 +0000
Message-ID: <59211.patch.4ef9f0387370@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211/commits/4ef9f03873708e9af0c66a1050f12c8729d65b9c
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fda6386408a945d4cd55376d793c704c9053de3)
---
 .../development/python-modules/sanic-testing/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sanic-testing/default.nix b/pkgs/development/python-modules/sanic-testing/default.nix
index 3fb60ebaa9e5..173e2b91ff79 100644
--- a/pkgs/development/python-modules/sanic-testing/default.nix
+++ b/pkgs/development/python-modules/sanic-testing/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "sanic-testing";
-  version = "0.8.2";
+  version = "22.3.0";
 
   src = fetchFromGitHub {
     owner = "sanic-org";
     repo = "sanic-testing";
     rev = "v${version}";
-    sha256 = "17fbb78gvic5s9nlcgwj817fq1f9j9d1d7z6n2ahhinmvyzl9gc8";
+    sha256 = "sha256-ZsLQA8rP4RrbVSUy5n0WZs903fnF7jtFqrIe5JVuRIg=";
   };
 
   outputs = [
@@ -23,11 +23,6 @@ buildPythonPackage rec {
     "testsout"
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "httpx>=0.18,<0.22" "httpx"
-  '';
-
   propagatedBuildInputs = [
     httpx
     sanic
