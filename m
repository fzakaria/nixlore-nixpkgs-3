From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.inline-snapshot: fix riscv64-linux build
Date: Sun, 06 Sep 2026 18:56:48 +0000
Message-ID: <560645.patch.6e117aed54df@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/6e117aed54df905f991c7d8b73d7ebd838246922
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inline-snapshot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 4997f6756729..f58eb2ae0634 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -16,6 +16,7 @@
   pytest-xdist,
   pytestCheckHook,
   rich,
+  stdenv,
   typing-extensions,
 }:
 
@@ -66,6 +67,9 @@ buildPythonPackage rec {
     # Tests don't play nice with pytest-xdist
     "tests/test_typing.py"
     # Sensitive to formatter versions
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+    # docs formatting checks diverge from committed examples on slow hardware
     "tests/test_docs.py"
   ];
 
