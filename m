From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykeepass: fix tests with pyotp 2.12
Date: Sat, 26 Dec 2026 18:19:38 +0000
Message-ID: <607720.patch.118e0b49eca0@nixpkgs.nixlore.dev>
In-Reply-To: <607720@nixpkgs.nixlore.dev>
References: <607720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607720/commits/118e0b49eca0c688dbc11b38fb57746e1d37742d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyotp 2.12 rejects the short secret in the test databases.
---
 pkgs/development/python-modules/pykeepass/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index a8986739b374..1ff5f77cdcea 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   argon2-cffi,
   construct,
@@ -24,6 +25,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-MGlkpnWTBO7m3u1v8yZiKMtXnEv+rsy6+J1mJILdx0I=";
   };
 
+  patches = [
+    # https://github.com/libkeepass/pykeepass/pull/438
+    (fetchpatch {
+      name = "fix-tests-with-pyotp-2.12.patch";
+      url = "https://github.com/libkeepass/pykeepass/commit/1a544586770be1d6359505472d32e7826566a55a.patch";
+      hash = "sha256-Ifaqe59+bwiv+4Ua8j+Kd0haCMQSeqgFZY+wj6Zxl70=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
