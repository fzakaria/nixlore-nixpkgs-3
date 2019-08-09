From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: default to long tests again
Date: Fri, 09 Aug 2019 19:47:01 +0000
Message-ID: <66396.r273329470@nixpkgs.nixlore.dev>
In-Reply-To: <66396@nixpkgs.nixlore.dev>
References: <66396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66396#pullrequestreview-273329470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sage appears to be broken on master:
```
builder for '/nix/store/00v27qr73l5lnr16l7519g233kj1rym0-python3.7-pyarrow-0.13.0.drv' failed with exit code 1; last 10 log lines:
  pyarrow/tests/test_parquet.py::test_read_single_row_group
    /nix/store/6q0cqz18lip5pb2vbdql4jxcin0498sj-python3.7-pandas-0.25.0/lib/python3.7/site-packages/pandas/core/dtypes/missing.py:444: DeprecationWarning: The truth value of an empty array is ambiguous. Returning False, but in future this will result in an error. Use `array.size > 0` to check that an array is not empty.
      if left_value != right_value:

  pyarrow/tests/test_pandas.py::TestListTypes::test_infer_lists
    /nix/store/6q0cqz18lip5pb2vbdql4jxcin0498sj-python3.7-pandas-0.25.0/lib/python3.7/site-packages/pandas/core/dtypes/missing.py:444: DeprecationWarning: elementwise comparison failed; this will raise an error in the future.
      if left_value != right_value:

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  = 1 failed, 1145 passed, 138 skipped, 5 xfailed, 789 warnings in 30.21 seconds =
cannot build derivation '/nix/store/m55pwqf3xykncg7zc01kv184l5a5c5hy-python3.7-awkward-0.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vzva877crq2bac18v17hgffdacjvs403-python3.7-google-cloud-bigquery-1.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jsfy41kn3p7r9dw7w10mnjzywgy73wzc-python3.7-ibis-framework-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nc70g6syrvm0isrg15sfad34rqcrl2qh-python3.7-uproot-methods-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hqdr8vwxza8q7kfrncf4z6kmkhq2i2sd-python3.7-uproot-3.7.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ys8ya3qyp7kimdr76i5l03k24lqn8qw8-python3.7-xgboost-0.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7sjjkjs93ashbhlgz2qi9x80l3bhh5a-jupyter-kernels.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vsq605szwpkx4iarv1bfmizq7g7hdj7c-sage-8.8.drv': 1 dependencies couldn't be built
```
