From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.praw does not build on nixos-unstable
Date: Mon, 10 Dec 2018 03:42:04 +0000
Message-ID: <51810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51810
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure why but seems like I need it when generating my i3/i3pystatus  configuration.

### Steps to reproduce

`nix-build -A python3Packages.praw ~/nixpkgs`

generates errors when running tests:
```
testfixtures/comparison.py:574: AssertionError

During handling of the above exception, another exception occurred:

self = <testfixtures.tests.test_shouldwarn.ShouldWarnTests testMethod=test_warn_not_expected>

    def test_warn_not_expected(self):
        with ShouldAssert(
            "sequence not as expected:\n\n"
            "same:\n[]\n\n"
            "expected:\n[]\n\n"
            "actual:\n[UserWarning('foo',)]"
        ):
            with warnings.catch_warnings(record=True) as backstop:
                with ShouldNotWarn():
>                   warnings.warn('foo')

testfixtures/tests/test_shouldwarn.py:35:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/contextlib.py:130: in __exit__
    self.gen.throw(type, value, traceback)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

expected_text = "sequence not as expected:\n\nsame:\n[]\n\nexpected:\n[]\n\nactual:\n[UserWarning('foo',)]"

    @contextmanager
    def ShouldAssert(expected_text):
        """
        A context manager to check that an :class:`AssertionError`
        is raised and its text is as expected.
        """
        try:
            yield
        except AssertionError as e:
            actual_text = str(e)
            if expected_text != actual_text:
                raise AssertionError(diff(expected_text, actual_text,
>                                         x_label='expected', y_label='actual'))
E               AssertionError: --- expected
E               +++ actual
E               @@ -7,4 +7,4 @@
E                []
E
E                actual:
E               -[UserWarning('foo',)]
E               +[UserWarning('foo')]
```
testfixtures/shouldraise.py:95: AssertionError
=============================== warnings summary ========================
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                 ~/nixpkgs
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 19.03.git.e85c1f5 (Koi)`

it's all that it prints, seems hung afterwards, maybe because of my remote builders it can't reach

CC maintainer @jgeerds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51810
