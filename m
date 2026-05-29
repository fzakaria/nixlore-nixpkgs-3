From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] doc/python: note caveats when substituting pytestCheckHook for unittestCheckHook
Date: Fri, 29 May 2026 05:29:06 +0000
Message-ID: <525430.patch.9346f61c3300@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/9346f61c3300843f44c53f905ab8ad3440223427
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 84acebb5ed5f..6566bb0e687a 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1632,7 +1632,13 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 }
 ```
 
-`pytest` is compatible with `unittest`, so in most cases you can use `pytestCheckHook` instead.
+`pytest` supports test cases defined for `unittest`, making it possible to use `pytestCheckHook` instead of `unittestCheckHook` for additional features such as fine-grained test selection, but with the following caveats:
+- There are subtle difference between the behaviour of `pytest` and `unittest`.
+  For example, the default filename pattern for `unittest` is `test*.py`, while `pytest` defaults to `test_*.py` or `*_test.py`.
+- `pytest` and `unittest` has different command-line interface.
+  Upstream-provided flags for `unittest` needs manual translation.
+- `pytest` is a third-party Python package that depends on other Python packages, while `unittest` is part of the Python standard library.
+  Beware of circular dependencies.
 
 #### Using stestrCheckHook {#using-stestrcheckhook}
 
