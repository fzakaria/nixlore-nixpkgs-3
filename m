From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.uvloop: skip `test_fs_event_rename` again
Date: Mon, 28 Dec 2026 03:20:39 +0000
Message-ID: <608326.patch.9f598656b9dd@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/9f598656b9dd2723709c3737d3c6e0af9b0e2c09
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032039.OZFe_jKanmY2FsQI7Z7-yAq4ve-uS8fXs9XvqC6lasM@z>

The class was renamed in 0.23.0 [1]. Unfortunately the test still
segfaults, so update `disabledTestPaths` to skip it. Allowing the
com.apple.FSEvents Mach service in the sandbox profile fixes the
segfault but results in a separate test failure.

[1]: https://github.com/MagicStack/uvloop/commit/8da4547a0f3d42744e9bdf1ce4ba3248df6cd791
---
 pkgs/development/python-modules/uvloop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 5abfac298a37..af09994f1cc4 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Segmentation fault
-    "tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
+    "tests/test_fs_event.py::Test_UV_FS_Event::test_fs_event_rename"
     # Broken: https://github.com/NixOS/nixpkgs/issues/160904
     "tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
   ]
