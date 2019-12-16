From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fpylll: fix arch tests
Date: Mon, 16 Dec 2019 21:13:56 +0000
Message-ID: <75796.patch.630c5f8e981e@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796/commits/630c5f8e981e10613ff93e2ec64b6f565014c0e1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fpylll/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
index 7bc4ed82fea7..08f036642202 100644
--- a/pkgs/development/python-modules/fpylll/default.nix
+++ b/pkgs/development/python-modules/fpylll/default.nix
@@ -45,11 +45,9 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    # Since upstream introduced --doctest-modules in
-    # https://github.com/fplll/fpylll/commit/9732fdb40cf1bd43ad1f60762ec0a8401743fc79,
-    # it is necessary to ignore import mismatches. Not sure why, but the files
-    # should be identical anyway.
-    PY_IGNORE_IMPORTMISMATCH=1 pytest
+    # avoid importing local files, and doing doc tests
+    cd tests
+    pytest
   '';
 
   meta = {
