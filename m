From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-asyncio: apply pytest 5.4 compatibility patch
Date: Sun, 29 Mar 2020 11:44:01 +0000
Message-ID: <83675.patch.6a7418658ab5@nixpkgs.nixlore.dev>
In-Reply-To: <83675@nixpkgs.nixlore.dev>
References: <83675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83675/commits/6a7418658ab5cbc5995f5365da1572402112b952
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-asyncio/default.nix          | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index 346530d4a819..3656ee519e2f 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest, isPy3k, isPy35, async_generator }:
+{ stdenv, buildPythonPackage, fetchPypi, fetchpatch, pytest, isPy3k, isPy35, async_generator }:
 buildPythonPackage rec {
   pname = "pytest-asyncio";
   version = "0.10.0";
@@ -10,6 +10,14 @@ buildPythonPackage rec {
     sha256 = "9fac5100fd716cbecf6ef89233e8590a4ad61d729d1732e0a96b84182df1daaf";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pytest-dev/pytest-asyncio/commit/6397a2255e3e9ef858439b164018438a8106f454.patch";
+      sha256 = "0dl365idhi2sjd8hbdpr6k0r16vzd942sa5dzl3ykawy80b6rbq8";
+      includes = [ "pytest_asyncio/plugin.py" ];
+    })
+  ];
+
   buildInputs = [ pytest ]
     ++ stdenv.lib.optionals isPy35 [ async_generator ];
 
