From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing python2.7-pandas-0.16.2 package
Date: Mon, 26 Oct 2015 12:59:23 +0000
Message-ID: <9207.c151124976@nixpkgs.nixlore.dev>
In-Reply-To: <9207@nixpkgs.nixlore.dev>
References: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207#issuecomment-151124976
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar For me it failed on a different test

```
======================================================================
ERROR: pandas.computation.tests.test_eval.TestAlignment.test_complex_series_frame_alignment('python',
 'python')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/cpp7m9jgqjcjcvrkc3fdn17zjn8mapv1-python2.7-nose-1.3.4/lib/python2.7/site-packages/
nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/computation/tests/test_eval.py", line 932, in check_complex_series_frame_ali
gnment
    expected = expected2 + df
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/ops.py", line 887, in f
    return self._combine_frame(other, na_op, fill_value, level)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/frame.py", line 3124, in _combine_frame
    this, other = self.align(other, join='outer', level=level, copy=False)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/generic.py", line 3374, in align
    fill_axis=fill_axis)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/generic.py", line 3401, in _align_frame
    return_indexers=True)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/index.py", line 2043, in join
    return_indexers=return_indexers)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/index.py", line 2071, in join
    join_index = self.union(other)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/index.py", line 1431, in union
    return self._wrap_union_result(other, result)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/index.py", line 1435, in _wrap_union_result
    return self.__class__(data=result, name=name)
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.16.2.dr
v-0/pandas-0.16.2/pandas/core/index.py", line 116, in __new__
    from pandas.tseries.period import PeriodIndex
  File "pandas/tslib.pyx", line 836, in pandas.tslib._Timestamp.__richcmp__ (pandas/tslib.c:15612)
    raise TypeError('Cannot compare type %r with type %r' %
TypeError: Cannot compare type 'Timestamp' with type 'int'

----------------------------------------------------------------------
Ran 17 tests in 14.066s
```

I cannot look into more detail right now.
