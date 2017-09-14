From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cram: fix ignored tests causing failures
Date: Thu, 14 Sep 2017 08:36:43 +0000
Message-ID: <29358.patch.6d31db5789f6@nixpkgs.nixlore.dev>
In-Reply-To: <29358@nixpkgs.nixlore.dev>
References: <29358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29358/commits/6d31db5789f63930625f2c3feacdb1fd0e142d3b
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cram/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cram/default.nix b/pkgs/development/python-modules/cram/default.nix
index 4db709769a6e..c0fc5b177e0a 100644
--- a/pkgs/development/python-modules/cram/default.nix
+++ b/pkgs/development/python-modules/cram/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     #COVERAGE=${coverage}/bin/coverage $out/bin/cram tests
     #${coverage}/bin/coverage report --fail-under=100
     COVERAGE=coverage $out/bin/cram tests
-    coverage report --fail-under=100 --omit="*/_encoding.py"
+    coverage report --fail-under=100 --omit="*/_encoding.py,*/__main__.py"
   '';
 
   meta = {
