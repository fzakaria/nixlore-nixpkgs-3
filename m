From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gocvr: fix test skipping
Date: Fri, 18 Dec 2026 00:11:54 +0000
Message-ID: <604011.patch.693a1cfa16bb@nixpkgs.nixlore.dev>
In-Reply-To: <604011@nixpkgs.nixlore.dev>
References: <604011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604011/commits/693a1cfa16bbfc6e853ee0a8a25a2d598ba83f5c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gcovr/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index c713c5c0e813..81558bbd4c10 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -106,8 +106,9 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # expect upstream WORKDIR setup `/gcovr`, test hashes use abspath
     "test_different_branches"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # conftest picks clang reference that cause differences
     "tests/noncode/test_noncode.py::test"
   ];
