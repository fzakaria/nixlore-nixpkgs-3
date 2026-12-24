From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.pydantic: fix CVE-2026-133428
Date: Thu, 24 Dec 2026 09:41:20 +0000
Message-ID: <606832.patch.5c6888516922@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/5c688851692248b3e3f457550acb5427093896ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094120.5_qXfIgzA1p1wQfKi-5bjnWOoqLze7Aa5ZHJfqJm6_o@z>

---
 .../python-modules/pydantic-core/default.nix          | 11 +++++++++++
 pkgs/development/python-modules/pydantic/default.nix  |  4 +++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index fdb5c4e29970..190cb1a03930 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   typing-extensions,
   pytestCheckHook,
@@ -31,6 +32,16 @@ let
 
     sourceRoot = "${src.name}/pydantic-core";
 
+    patchFlags = [ "-p2" ];
+    patches = [
+      (fetchpatch {
+        pname = "CVE-2026-133428";
+        name = "CVE-2026-133428.patch";
+        url = "https://github.com/pydantic/pydantic/commit/b4028f9d87e34750e53be0ba011d70f3c0fcc94e.patch";
+        hash = "sha256-lDsvom0Lcb5a/ukASiR9kyxJkB1s/nqX22yNmr+MryE=";
+      })
+    ];
+
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit
         pname
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index 08df80d3936b..e4b51240b480 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -46,7 +46,9 @@ buildPythonPackage rec {
       excludes = [ "uv.lock" ];
       hash = "sha256-azclSDYY/H8RcerNvI07njwLzr8fyIZ17nM18y/edVo=";
     })
-  ];
+  ]
+  # Keep bundled core tests consistent with the patched dependency.
+  ++ pydantic-core.patches;
 
   postPatch = ''
     sed -i "/--benchmark/d" pyproject.toml
