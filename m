From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandas 0.20.3 fails to build on unstable
Date: Tue, 17 Oct 2017 12:27:18 +0000
Message-ID: <30507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30507
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since my last NixOS update pandas does not pass its test suite. The versions are pandas 0.20.3 with numpy 1.13.2.

### Steps to reproduce

Build this derivation:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "foo";
  buildInputs = [
    (pkgs.python36.withPackages (packages: with packages; [
      pandas
    ]))
  ];
}
```
### Error message
```
=================================== FAILURES ===================================
________________________ TestMixedIntIndex.test_argsort ________________________

self = <pandas.tests.indexes.test_base.TestMixedIntIndex object at 0x7fffac5f9f60>

    def test_argsort(self):
        idx = self.create_index()
        if PY36:
            with tm.assert_raises_regex(TypeError, "'>' not supported"):
>               result = idx.argsort()

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1822: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), args = (), kwargs = {}
result = array([0, 'a', 1, 'b', 2, 'c'], dtype=object)

    def argsort(self, *args, **kwargs):
        """
            Returns the indices that would sort the index and its
            underlying data.
    
            Returns
            -------
            argsorted : numpy array
    
            See also
            --------
            numpy.ndarray.argsort
            """
        result = self.asi8
        if result is None:
            result = np.array(self)
>       return result.argsort(*args, **kwargs)
E       TypeError: '<' not supported between instances of 'str' and 'int'

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/core/indexes/base.py:2091: TypeError

During handling of the above exception, another exception occurred:

self = <pandas.tests.indexes.test_base.TestMixedIntIndex object at 0x7fffac5f9f60>

    def test_argsort(self):
        idx = self.create_index()
        if PY36:
            with tm.assert_raises_regex(TypeError, "'>' not supported"):
>               result = idx.argsort()

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1822: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/util/testing.py:2545: in __exit__
    return self.exception_matches(exc_type, exc_value, trace_back)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/util/testing.py:2580: in exception_matches
    raise_with_traceback(e, trace_back)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/compat/__init__.py:344: in raise_with_traceback
    raise exc.with_traceback(traceback)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1822: in test_argsort
    result = idx.argsort()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), args = (), kwargs = {}
result = array([0, 'a', 1, 'b', 2, 'c'], dtype=object)

    def argsort(self, *args, **kwargs):
        """
            Returns the indices that would sort the index and its
            underlying data.
    
            Returns
            -------
            argsorted : numpy array
    
            See also
            --------
            numpy.ndarray.argsort
            """
        result = self.asi8
        if result is None:
            result = np.array(self)
>       return result.argsort(*args, **kwargs)
E       AssertionError: "'>' not supported" does not match "'<' not supported between instances of 'str' and 'int'"

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/core/indexes/base.py:2091: AssertionError
_____________________ TestMixedIntIndex.test_numpy_argsort _____________________

obj = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), method = 'argsort'
args = (), kwds = {'axis': -1, 'kind': 'quicksort', 'order': None}

    def _wrapfunc(obj, method, *args, **kwds):
        try:
>           return getattr(obj, method)(*args, **kwds)

/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:57: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), args = ()
kwargs = {'axis': -1, 'kind': 'quicksort', 'order': None}
result = array([0, 'a', 1, 'b', 2, 'c'], dtype=object)

    def argsort(self, *args, **kwargs):
        """
            Returns the indices that would sort the index and its
            underlying data.
    
            Returns
            -------
            argsorted : numpy array
    
            See also
            --------
            numpy.ndarray.argsort
            """
        result = self.asi8
        if result is None:
            result = np.array(self)
>       return result.argsort(*args, **kwargs)
E       TypeError: '<' not supported between instances of 'str' and 'int'

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/core/indexes/base.py:2091: TypeError

During handling of the above exception, another exception occurred:

self = <pandas.tests.indexes.test_base.TestMixedIntIndex object at 0x7fffaeb88358>

    def test_numpy_argsort(self):
        idx = self.create_index()
        if PY36:
            with tm.assert_raises_regex(TypeError, "'>' not supported"):
>               result = np.argsort(idx)

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1835: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

a = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), axis = -1
kind = 'quicksort', order = None

    def argsort(a, axis=-1, kind='quicksort', order=None):
        """
        Returns the indices that would sort an array.
    
        Perform an indirect sort along the given axis using the algorithm specified
        by the `kind` keyword. It returns an array of indices of the same shape as
        `a` that index data along the given axis in sorted order.
    
        Parameters
        ----------
        a : array_like
            Array to sort.
        axis : int or None, optional
            Axis along which to sort.  The default is -1 (the last axis). If None,
            the flattened array is used.
        kind : {'quicksort', 'mergesort', 'heapsort'}, optional
            Sorting algorithm.
        order : str or list of str, optional
            When `a` is an array with fields defined, this argument specifies
            which fields to compare first, second, etc.  A single field can
            be specified as a string, and not all fields need be specified,
            but unspecified fields will still be used, in the order in which
            they come up in the dtype, to break ties.
    
        Returns
        -------
        index_array : ndarray, int
            Array of indices that sort `a` along the specified axis.
            If `a` is one-dimensional, ``a[index_array]`` yields a sorted `a`.
    
        See Also
        --------
        sort : Describes sorting algorithms used.
        lexsort : Indirect stable sort with multiple keys.
        ndarray.sort : Inplace sort.
        argpartition : Indirect partial sort.
    
        Notes
        -----
        See `sort` for notes on the different sorting algorithms.
    
        As of NumPy 1.4.0 `argsort` works with real/complex arrays containing
        nan values. The enhanced sort order is documented in `sort`.
    
        Examples
        --------
        One dimensional array:
    
        >>> x = np.array([3, 1, 2])
        >>> np.argsort(x)
        array([1, 2, 0])
    
        Two-dimensional array:
    
        >>> x = np.array([[0, 3], [2, 2]])
        >>> x
        array([[0, 3],
               [2, 2]])
    
        >>> np.argsort(x, axis=0)
        array([[0, 1],
               [1, 0]])
    
        >>> np.argsort(x, axis=1)
        array([[0, 1],
               [0, 1]])
    
        Sorting with keys:
    
        >>> x = np.array([(1, 0), (0, 1)], dtype=[('x', '<i4'), ('y', '<i4')])
        >>> x
        array([(1, 0), (0, 1)],
              dtype=[('x', '<i4'), ('y', '<i4')])
    
        >>> np.argsort(x, order=('x','y'))
        array([1, 0])
    
        >>> np.argsort(x, order=('y','x'))
        array([0, 1])
    
        """
>       return _wrapfunc(a, 'argsort', axis=axis, kind=kind, order=order)

/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:907: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), method = 'argsort'
args = (), kwds = {'axis': -1, 'kind': 'quicksort', 'order': None}

    def _wrapfunc(obj, method, *args, **kwds):
        try:
            return getattr(obj, method)(*args, **kwds)
    
        # An AttributeError occurs if the object does not have
        # such a method in its class.
    
        # A TypeError occurs if the object does have such a method
        # in its class, but its signature is not identical to that
        # of NumPy's. This situation has occurred in the case of
        # a downstream library like 'pandas'.
        except (AttributeError, TypeError):
>           return _wrapit(obj, method, *args, **kwds)

/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:67: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), method = 'argsort'
args = (), kwds = {'axis': -1, 'kind': 'quicksort', 'order': None}
wrap = <bound method Index.__array_wrap__ of Index([0, 'a', 1, 'b', 2, 'c'], dtype='object')>

    def _wrapit(obj, method, *args, **kwds):
        try:
            wrap = obj.__array_wrap__
        except AttributeError:
            wrap = None
>       result = getattr(asarray(obj), method)(*args, **kwds)
E       TypeError: '<' not supported between instances of 'str' and 'int'

/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:47: TypeError

During handling of the above exception, another exception occurred:

self = <pandas.tests.indexes.test_base.TestMixedIntIndex object at 0x7fffaeb88358>

    def test_numpy_argsort(self):
        idx = self.create_index()
        if PY36:
            with tm.assert_raises_regex(TypeError, "'>' not supported"):
>               result = np.argsort(idx)

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1835: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/util/testing.py:2545: in __exit__
    return self.exception_matches(exc_type, exc_value, trace_back)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/util/testing.py:2580: in exception_matches
    raise_with_traceback(e, trace_back)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/compat/__init__.py:344: in raise_with_traceback
    raise exc.with_traceback(traceback)
/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/indexes/test_base.py:1835: in test_numpy_argsort
    result = np.argsort(idx)
/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:907: in argsort
    return _wrapfunc(a, 'argsort', axis=axis, kind=kind, order=order)
/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:67: in _wrapfunc
    return _wrapit(obj, method, *args, **kwds)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = Index([0, 'a', 1, 'b', 2, 'c'], dtype='object'), method = 'argsort'
args = (), kwds = {'axis': -1, 'kind': 'quicksort', 'order': None}
wrap = <bound method Index.__array_wrap__ of Index([0, 'a', 1, 'b', 2, 'c'], dtype='object')>

    def _wrapit(obj, method, *args, **kwds):
        try:
            wrap = obj.__array_wrap__
        except AttributeError:
            wrap = None
>       result = getattr(asarray(obj), method)(*args, **kwds)
E       AssertionError: "'>' not supported" does not match "'<' not supported between instances of 'str' and 'int'"

/nix/store/x9jax47c5yf4iyj907flb1z5s36w7l6v-python3.6-numpy-1.13.2/lib/python3.6/site-packages/numpy/core/fromnumeric.py:47: AssertionError
____________________ TestSeriesIndexing.test_basic_indexing ____________________

self = <pandas.tests.series.test_indexing.TestSeriesIndexing object at 0x7fff2a5a8be0>

    def test_basic_indexing(self):
        s = Series(np.random.randn(5), index=['a', 'b', 'a', 'a', 'b'])
    
        pytest.raises(IndexError, s.__getitem__, 5)
        pytest.raises(IndexError, s.__setitem__, 5, 0)
    
        pytest.raises(KeyError, s.__getitem__, 'c')
    
        s = s.sort_index()
    
        pytest.raises(IndexError, s.__getitem__, 5)
>       pytest.raises(IndexError, s.__setitem__, 5, 0)
E       Failed: DID NOT RAISE <class 'IndexError'>

/nix/store/qs1zzdqq991z5c9fngmdvqdxr8z111rq-python3.6-pandas-0.20.3/lib/python3.6/site-packages/pandas/tests/series/test_indexing.py:1629: Failed
```
## Technical details

* System: 18.03pre117981.88b853eb80 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre117981.88b853eb80
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30507
