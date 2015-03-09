From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-modules: enables support for pypy in sphinxcontrib-httpdomain
Date: Mon, 09 Mar 2015 11:33:52 +0000
Message-ID: <6728.patch.6ee8c746c26c@nixpkgs.nixlore.dev>
In-Reply-To: <6728@nixpkgs.nixlore.dev>
References: <6728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6728/commits/6ee8c746c26c709e829f34890d6fe4547cc7629b
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the issue #6548 is closed thanks to iElectric we can now use
sphinxcontrib-httpdomain with pypy.
---
 pkgs/top-level/python-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f91ba7e9ebf4..c5eba265d32a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10512,9 +10512,6 @@ let
   sphinxcontrib_httpdomain = buildPythonPackage (rec {
     name = "sphinxcontrib-httpdomain-1.3.0";
 
-    # See issue #6548
-    disabled = isPyPy;
-
     # Check is disabled due to this issue:
     # https://bitbucket.org/pypa/setuptools/issue/137/typeerror-unorderable-types-str-nonetype
     doCheck = false;
