From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] doc/python: unittestCheckHook: document existing attributes
Date: Fri, 29 May 2026 05:29:07 +0000
Message-ID: <525430.patch.809ffc9f6748@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/809ffc9f6748e44f6d4ab28f05d156e33fde1689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document
* dontUseUnittestCheck
* dontUsePytestDiscover
* unittestFlags.
---
 doc/languages-frameworks/python.section.md | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 6566bb0e687a..2f0c21cb5eb1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1632,6 +1632,22 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 }
 ```
 
+`unittestCheckHook` recognizes the following attributes:
+
+`dontUseUnittestCheck` (boolean, default to `false`)
+
+: Whether to opt out the default `unittestCheckPhase` execution.
+
+`dontUseUnittestDiscover` (boolean, default to `false`)
+
+: Whether to opt out the `unittest`'s test file discovery feature, i.e., invoke `python3 -m unittest path1 [path2 ...]` instead of `python3 -m unittest discover`.
+
+  Default to `false` as most projects uses `pytest discover`.
+
+`unittestFlags` (list, default to `[ ]`)
+
+: Additional flags to append to the `python3 -m unittest` command.
+
 `pytest` supports test cases defined for `unittest`, making it possible to use `pytestCheckHook` instead of `unittestCheckHook` for additional features such as fine-grained test selection, but with the following caveats:
 - There are subtle difference between the behaviour of `pytest` and `unittest`.
   For example, the default filename pattern for `unittest` is `test*.py`, while `pytest` defaults to `test_*.py` or `*_test.py`.
