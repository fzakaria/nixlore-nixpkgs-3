From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python nibabel: remove failing test 1.10.1
Date: Tue, 06 Oct 2015 15:28:53 +0000
Message-ID: <10255.patch.d1975ca95f63@nixpkgs.nixlore.dev>
In-Reply-To: <10255@nixpkgs.nixlore.dev>
References: <10255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10255/commits/d1975ca95f63d62e05a3ab3dee6e63edf433756c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c61f049c0d22..dc7e53836d92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9143,8 +9143,13 @@ let
 
     # Test does not work on Py3k because it calls 'python'.
     # https://github.com/nipy/nibabel/issues/341
+
+    # Test fails with numpy 1.10.1: ERROR: nibabel.tests.test_proxy_api.TestPARRECAPI.test_proxy_slicing
+    # See https://github.com/nipy/nibabel/pull/358
+    # and https://github.com/numpy/numpy/issues/6491
     preCheck = ''
       rm nisext/tests/test_testers.py
+      rm nibabel/tests/test_proxy_api.py
     '';
 
     meta = {
