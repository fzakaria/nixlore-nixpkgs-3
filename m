From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Sat, 18 Jan 2020 00:07:51 +0000
Message-ID: <77796.c575841355@nixpkgs.nixlore.dev>
In-Reply-To: <77796@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-575841355
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error output:
```
=================================== FAILURES ===================================
___________________________ TOperonEdit.test_dry_run ___________________________

self = <tests.test_operon.TOperonEdit testMethod=test_dry_run>

    def test_dry_run(self):
        if os.name == "nt" or sys.platform == "darwin":
            return

        realitems = lambda s: [(k, s[k]) for k in s.realkeys()]

        os.environ["VISUAL"] = "truncate -s 0"
        old_items = realitems(self.s)
        os.utime(self.f, (42, 42))
>       e = self.check_true(["edit", "--dry-run", self.f], False, True)[1]

tests/test_operon.py:369:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_operon.py:55: in check_true
    return self._check(args, True, so, se, **kwargs)
tests/test_operon.py:64: in _check
    self.failUnlessEqual(s == 0, success, msg=repr((s, o, e)))
tests/__init__.py:40: in assertEqual
    super().assertEqual(second, first, msg)
E   AssertionError: True != False : (1, '', 'edit: No changes detected\n')
_________________________ TOperonEdit.test_remove_all __________________________

self = <tests.test_operon.TOperonEdit testMethod=test_remove_all>

    def test_remove_all(self):
        if os.name == "nt" or sys.platform == "darwin":
            return

        os.environ["VISUAL"] = "truncate -s 0"
        os.utime(self.f, (42, 42))
>       self.check_true(["edit", self.f], False, False)

tests/test_operon.py:385:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_operon.py:55: in check_true
    return self._check(args, True, so, se, **kwargs)
tests/test_operon.py:64: in _check
    self.failUnlessEqual(s == 0, success, msg=repr((s, o, e)))
tests/__init__.py:40: in assertEqual
    super().assertEqual(second, first, msg)
E   AssertionError: True != False : (1, '', 'edit: No changes detected\n')
```
My guess is it's some sort of permissions error, but I haven't had the time to look into too closely.
