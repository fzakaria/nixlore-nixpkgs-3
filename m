From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/63] python3Packages.pykaleidescape: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:33 +0000
Message-ID: <608646.patch.a7ed14516499@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/a7ed14516499f0359f68f3bd1ba395429fea13fa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201533.mh8KWGp15OAz38f-Gmww5WgaddPj0o3azEuMuawQAyM@z>

---
 pkgs/development/python-modules/pykaleidescape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykaleidescape/default.nix b/pkgs/development/python-modules/pykaleidescape/default.nix
index f3eb2df5af91..84735e486891 100644
--- a/pkgs/development/python-modules/pykaleidescape/default.nix
+++ b/pkgs/development/python-modules/pykaleidescape/default.nix
@@ -5,7 +5,7 @@
   dnspython,
   fetchFromGitHub,
   pytest-asyncio_0,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pythonAtLeast,
   setuptools,
 }:
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "kaleidescape" ];
