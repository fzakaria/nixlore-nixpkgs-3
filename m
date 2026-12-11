From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmengine: disable test that tries to access /tmp directly
Date: Fri, 11 Dec 2026 18:21:47 +0000
Message-ID: <600944.patch.bde176c60dc9@nixpkgs.nixlore.dev>
In-Reply-To: <600944@nixpkgs.nixlore.dev>
References: <600944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600944/commits/bde176c60dc97a27631829e736aabe37289fa21f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index 0f3c77ebbb89..f44e8d18d5fb 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -124,6 +124,9 @@ buildPythonPackage (finalAttrs: {
 
     # AttributeError: type object 'MagicMock' has no attribute ...
     "tests/test_fileio/test_backends/test_petrel_backend.py::TestPetrelBackend"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: '/build/tmpmy8vhw43...
+    "tests/test_runner/test_runner.py::TestRunner::test_test"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: attempt to insert nil object from objects[1]
