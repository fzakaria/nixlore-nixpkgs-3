From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.uvloop: re-enable a test on Darwin
Date: Mon, 28 Dec 2026 03:20:44 +0000
Message-ID: <608326.patch.b99e547a9833@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/b99e547a98334d7a9ffc25b7612e4cedf0aa36fb
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032044.zJq9WSVqQQlq2338bzPuzRGyMhH5CZFFopQB4CAtBdI@z>

I no longer see test_create_ssl_server_manual_connection_lost fail.
---
 pkgs/development/python-modules/uvloop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index af09994f1cc4..b788d0a5decb 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -81,8 +81,6 @@ buildPythonPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Segmentation fault
     "tests/test_fs_event.py::Test_UV_FS_Event::test_fs_event_rename"
-    # Broken: https://github.com/NixOS/nixpkgs/issues/160904
-    "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
   ]
   ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
     # SSL record layer failures & ConnectionResetError
