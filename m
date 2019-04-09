From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.sanic-auth: disable failing test
Date: Tue, 09 Apr 2019 13:34:35 +0000
Message-ID: <59211.patch.8f2211f0c6d5@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211/commits/8f2211f0c6d5fe5ea501c53b32e2835e81fb481e
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 664bd428bddba266190ada12a9f11f406f7df799)
---
 pkgs/development/python-modules/sanic-auth/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sanic-auth/default.nix b/pkgs/development/python-modules/sanic-auth/default.nix
index c854017ae782..9e915dd66ed1 100644
--- a/pkgs/development/python-modules/sanic-auth/default.nix
+++ b/pkgs/development/python-modules/sanic-auth/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     sanic-testing
   ];
 
+  disabledTests = [
+    # incompatible with sanic>=22.3.0
+    "test_login_required"
+  ];
+
   postPatch = ''
     # Support for httpx>=0.20.0
     substituteInPlace tests/test_auth.py \
