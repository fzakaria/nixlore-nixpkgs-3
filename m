From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pythonparser: Python 3.7 not supported
Date: Fri, 18 Jan 2019 00:44:46 +0000
Message-ID: <54231.patch.16587d45c2c7@nixpkgs.nixlore.dev>
In-Reply-To: <54231@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231/commits/16587d45c2c7c39e2ca35463655ed026fd32f71d
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of tests fail with:

    NotImplementedError: pythonparser.lexer.Lexer cannot lex Python (3, 7)

Disable for Python 3.7 and above.
---
 .../python-modules/pythonparser/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
index f75c2a55d521..05a17ed6bc22 100644
--- a/pkgs/development/python-modules/pythonparser/default.nix
+++ b/pkgs/development/python-modules/pythonparser/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , python
+, pythonAtLeast
 , regex
 }:
 
@@ -9,6 +10,16 @@ buildPythonPackage rec {
   pname = "pythonparser";
   version = "1.3";
 
+  # Under 3.7 a couple of tests fail with:
+  #   NotImplementedError: pythonparser.lexer.Lexer cannot lex Python (3, 7)
+  # Disable for Python 3.7 and above.
+
+  # According to https://github.com/m-labs/pythonparser/issues/20 3.6 support
+  # is incomplete, but it does build and test, and can be run under 3.6 to
+  # parse 3.5-compatible source.
+
+  disabled = pythonAtLeast "3.7";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0qby6w2pcfwxi4w62rly08d9wj32amf6m7rmbrqw0xz6mirq7rrp";
