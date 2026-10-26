From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.unittestCheckHook: add some structural flag support
Date: Mon, 26 Oct 2026 17:27:18 +0000
Message-ID: <525430.rc4380369592@nixpkgs.nixlore.dev>
In-Reply-To: <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.patch.78170363cf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r4380369592
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026172718.wr8fvgFqVd3oylZWftz3AKQaicgCvdri0dM-SEa6J_I@z>

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -485,12 +485,83 @@ in
> [...]
> +            };
> +            test-khanaa-disabledTests = test-khanaa.overrideAttrs {
> +              pname = "test-unittestCheckHook-disabledTests";
> +              disabledTests = [
> +                "test_general"
> +                "test_setting_form"
> +              ];
> +            };

When running this passthru test, it reports running 22 tests, just as `test-khanaa` 🤔 

When trying a basic test file:
```py
import unittest


class TestSelection(unittest.TestCase):
    def test_good(self):
        pass

    def test_bad(self):
        self.fail("ohno")

    def test_2_bad(self):
        self.fail("ohno 2")

```

with 
```py
  disabledTests = [
    "test_bad"
    "test_2_bad"
  ];
```

it also fails, running the 3 tests (where it should be only 1!):
```
Executing unittestCheckPhase
unittest flags: discover -k\[\!\(test_bad\|test_2_bad\)\]
FF.
======================================================================
FAIL: test_2_bad (test_selection.TestSelection.test_2_bad)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/test/test_selection.py", line 11, in test_2_bad
    self.fail("ohno 2")
    ~~~~~~~~~^^^^^^^^^^
AssertionError: ohno 2

======================================================================
FAIL: test_bad (test_selection.TestSelection.test_bad)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/test/test_selection.py", line 8, in test_bad
    self.fail("ohno")
    ~~~~~~~~~^^^^^^^^
AssertionError: ohno

----------------------------------------------------------------------
Ran 3 tests in 0.000s
```

## 

Looking at `clize` test suite, removing the `disabledTests` cause 4 failures, but 3 of the filters are not effective, only `test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_free_text` is.

I tested with my small package and theses 2 form filter properly
```nix
  disabledTests = [
    "test_selection.TestSelection.test_bad"
    "TestSelection.test_2_bad"
  ];
```
while referencing the test method name only dont do anything!
