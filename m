From: "benhamad" <benhamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandas build is failing due to tests failure
Date: Tue, 02 Jan 2018 19:21:11 +0000
Message-ID: <33343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33343
X-GitHub-Login: benhamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pandas build is failing due to 0778a70335cd0f655919c32f9c927b3eb37ae9eb. This is confirmed at https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=884294
```
=================================== FAILURES ===================================
_________________________ TestSafeSort.test_unsortable _________________________

self = <pandas.tests.test_algos.TestSafeSort object at 0x7fffb449e6d0>

    def test_unsortable(self):
        # GH 13714
        arr = np.array([1, 2, datetime.now(), 0, 3], dtype=object)
        if compat.PY2 and not pd._np_version_under1p10:
            # RuntimeWarning: tp_compare didn't return -1 or -2 for exception
            with tm.assert_produces_warning(RuntimeWarning):
>               pytest.raises(TypeError, algos.safe_sort, arr)

/nix/store/7k39hn4iqybzjhjmwk4cr77pcbja7lg7-python2.7-pandas-0.20.3/lib/python2.7/site-packages/pandas/tests/test_algos.py:131: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/f8phnzpvr67l1r18xbhbwsr4cskqacys-python-2.7.14/lib/python2.7/contextlib.py:24: in __exit__
    self.gen.next()
```
### Steps to reproduce
Checkout to the revision from above and then run
```
nix-build -A pythonPackages.pandas
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33343
