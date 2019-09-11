From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.scikitlearn: broken test with numpy 1.17.2
Date: Wed, 11 Sep 2019 11:56:30 +0000
Message-ID: <68494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68494
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently the `scikitlearn` python 3.7 module (the other versions likely too, but I have not tested this yet) fails due to some numeric discrepancy caused by a recent upgrade of `numpy`. This breaks ~26 downstream packages. I'm filing this to keep track of this for https://github.com/NixOS/nixpkgs/issues/68361 and am currently bisecting to confirm and test some other versions too.

This is caused by a singular test failure:
```
=================================== FAILURES ===================================
_______________________________ test_lda_predict _______________________________

    def test_lda_predict():
        # Test LDA classification.
        # This checks that LDA implements fit and predict and returns correct
        # values for simple toy data.
        for test_case in solver_shrinkage:
            solver, shrinkage = test_case
            clf = LinearDiscriminantAnalysis(solver=solver, shrinkage=shrinkage)
            y_pred = clf.fit(X, y).predict(X)
            assert_array_equal(y_pred, y, 'solver %s' % solver)
    
            # Assert that it works with 1D data
            y_pred1 = clf.fit(X1, y).predict(X1)
            assert_array_equal(y_pred1, y, 'solver %s' % solver)
    
            # Test probability estimates
            y_proba_pred1 = clf.predict_proba(X1)
            assert_array_equal((y_proba_pred1[:, 1] > 0.5) + 1, y,
                               'solver %s' % solver)
            y_log_proba_pred1 = clf.predict_log_proba(X1)
            assert_array_almost_equal(np.exp(y_log_proba_pred1), y_proba_pred1,
>                                     8, 'solver %s' % solver)
E           AssertionError: 
E           Arrays are not almost equal to 8 decimals
E           solver svd
E           Mismatch: 16.7%
E           Max absolute difference: 5.9604645e-08
E           Max relative difference: 4.7683716e-07
E            x: array([[9.9999994e-01, 1.1253517e-07],
E                  [9.9966466e-01, 3.3535002e-04],
E                  [9.9966466e-01, 3.3535002e-04],...
E            y: array([[9.99999881e-01, 1.12535155e-07],
E                  [9.99664664e-01, 3.35350138e-04],
E                  [9.99664664e-01, 3.35350138e-04],...
```
Upstream issue: https://github.com/scikit-learn/scikit-learn/issues/14547
Full hydra log: https://hydra.nixos.org/build/100457128/nixlog/1

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A python37Packages.scikitlearn` on `master` or `release-19.09`.
2. test fails

**Expected behavior**
Tests should pass.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pythonPackages.scikitlearn
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68494
