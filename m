From: "Josef Kemetmueller" <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python35: Make distutils call C++ compiler when needed
Date: Tue, 25 Jul 2017 22:34:17 +0000
Message-ID: <27649.patch.2b177e230476@nixpkgs.nixlore.dev>
In-Reply-To: <27649@nixpkgs.nixlore.dev>
References: <27649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27649/commits/2b177e2304761df6430ce684473cd2a8b285d1bc
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/3.5/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 32bc0e22d1da..cd3ea4d24707 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -65,6 +65,11 @@ in stdenv.mkDerivation {
   '';
 
   patches = [
+    (fetchpatch { # Make distutils choose CXX to compile C++, see https://bugs.python.org/issue1222585
+      url = "https://bugs.python.org/file47046/python-3.x-distutils-C++.patch";
+      sha256 = "0dgdn9k2kmw4wh90vdnjcrnn97ylxgx7mbn9l87fwz6j501jqvk8";
+      addPrefixes = true;
+    })
     ./no-ldconfig.patch
   ];
 
