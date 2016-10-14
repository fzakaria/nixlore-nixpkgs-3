From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3: Add `python` symlink
Date: Fri, 14 Oct 2016 18:04:16 +0000
Message-ID: <19554.patch.3b49112f25fa@nixpkgs.nixlore.dev>
In-Reply-To: <19554@nixpkgs.nixlore.dev>
References: <19554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19554/commits/3b49112f25fa035cf04e449292f79cb2c692e69c
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a symlink for "python" in the python3 derivation to provide a
default Python executable.
---
 pkgs/development/interpreters/python/cpython/3.5/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index b7839d9f4a13..828d8226b2ad 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -89,6 +89,9 @@ in stdenv.mkDerivation {
 
     # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
     echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
+
+    # Use Python3 as default python
+    ln -s "$out/bin/python3" "$out/bin/python"
   '';
 
   postFixup = ''
