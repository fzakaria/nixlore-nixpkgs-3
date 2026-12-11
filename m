From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] python3Packages.pyezvizapi: disable some tests
Date: Fri, 11 Dec 2026 15:23:35 +0000
Message-ID: <600851.patch.078acb9bf856@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/078acb9bf85608d7beed7d50bf28e54992556641
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152335.4zdCuYetskV7j5Jl-Gkq9JH5ZDiXalgDnepFgkNjjbE@z>

```python
=========================== short test summary info ============================
FAILED tests/streaming/media/test_shared_clock.py::test_shared_atomic_replace_preserves_existing_permissions[420] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
FAILED tests/streaming/media/test_shared_clock.py::test_shared_atomic_replace_preserves_existing_permissions[416] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
FAILED tests/streaming/media/test_shared_clock.py::test_shared_atomic_replace_preserves_existing_permissions[384] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
FAILED tests/streaming/media/test_shared_clock.py::test_shared_atomic_replace_preserves_symlink_target[True-True] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
FAILED tests/streaming/media/test_shared_clock.py::test_shared_atomic_replace_preserves_symlink_target[False-True] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
FAILED tests/streaming/media/test_shared_clock.py::test_shared_replacement_copies_ownership_before_mode[True] - OSError: [Errno 95] Operation not supported: '/build/pytest-of-nixbld/pytes...
6 failed, 6923 passed, 120 skipped, 163 deselected in 96.19s (0:01:36)
```
---
 pkgs/development/python-modules/pyezvizapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index d8d80deb281e..1a3395dcc151 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage (finalAttrs: {
     # ffmpeg fails
     "test_native_timing_remux_preserves_variable_video_and_missing_aac"
     # OSError: [Errno 95] Operation not supported
+    "test_shared_atomic_replace_preserves_existing_permissions"
+    "test_shared_atomic_replace_preserves_symlink_target"
+    "test_shared_replacement_copies_ownership_before_mode"
     "test_shared_replacement_preserves_xattrs_or_leaves_original"
     "test_shared_replacement_restores_posix_acl_after_mode"
   ];
