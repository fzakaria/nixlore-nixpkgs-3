From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: 1.4.1 -> 1.5.0
Date: Thu, 08 Aug 2019 14:31:52 +0000
Message-ID: <65997.c519544050@nixpkgs.nixlore.dev>
In-Reply-To: <65997@nixpkgs.nixlore.dev>
References: <65997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65997#issuecomment-519544050
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/8ydjqrlby929cyic0qz44wgr3lvaf2j8-python3.7-scikit-learn-0.21.2.drv' failed with exit code 1; last 10 log lines:
  utils/tests/test_validation.py::test_check_array_force_all_finiteinvalid[csr_matrix-nan-1-Input contains NaN, infinity]
    /nix/store/sq5bhiz1gszpykrklym3p0smccmvi2fr-python3.7-scipy-1.3.0/lib/python3.7/site-packages/scipy/sparse/_index.py:69: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil_matrix is more efficient.
      self._set_intXint(row, col, x.flat[0])
  
  utils/tests/test_validation.py::test_np_matrix
    /nix/store/nzkcc4xcawfrijr0c8nay8cpqfiipzaq-python3.7-scikit-learn-0.21.2/lib/python3.7/site-packages/sklearn/utils/tests/test_validation.py:114: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
      assert not isinstance(as_float_array(np.matrix(X)), np.matrix)
  
  -- Docs: https://docs.pytest.org/en/latest/warnings.html
   1 failed, 12156 passed, 149 skipped, 1 deselected, 3 xfailed, 1910 warnings in 487.73 seconds
```

@GrahamcOfBorg build python37Packages.optuna
