From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Tue, 30 Jul 2019 07:31:26 +0000
Message-ID: <64195.c516300890@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-516300890
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sundials itself seems to build with lapack - hurrah! - but when I try to use it in scikits-odes I get test failures. N.B. I have *no* overlays.

```
nix-shell -I nixpkgs=~/nixpkgs -p python37Packages.scikits-odes --run "python3"
```

```
============================= test session starts ==============================
platform darwin -- Python 3.7.4, pytest-4.6.3, py-1.7.0, pluggy-0.12.0
rootdir: /nix/store/zr1yaxwiprrpgxa3caf76iy4fzjblr26-python3.7-scikits.odes-2.4.0/lib/python3.7/site-packages/scikits/odes/tests
collected 81 items

test_dae.py ....                                                         [  4%]
test_dop.py .                                                            [  6%]
test_get_info.py .....                                                   [ 12%]
test_odeint.py ..F..                                                     [ 18%]
test_on_funcs.py ............                                            [ 33%]
test_on_funcs_ida.py ............                                        [ 48%]
test_user_return_vals_cvode.py ........................                  [ 77%]
test_user_return_vals_ida.py ..................                          [100%]

=================================== FAILURES ===================================
_________________________ test_odeint_banded_jacobian __________________________

    def test_odeint_banded_jacobian():
        # Test the use of the `Dfun`, `ml` and `mu` options of odeint default bdf
        # solver

        def func(t, y, rhs):
            rhs[:] = c.dot(y)
            return 0

        def jac(t, y, fy, J):
            J[:,:] = c
            return 0

        def bjac1_rows(t, y, fy, J):
            J[:,:] = cband1
            return 0

        def bjac2_rows(t, y, fy, J):
            # define BAND_ELEM(A,i,j) ((A->cols)[j][(i)-(j)+(A->s_mu)])
            J[:,:] = cband2
            return 0

        y0 = np.ones(4)
        t = np.array([0, 5, 10, 100])

        # Use the full Jacobian.
        sol1 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             jacfn=jac)

        # Use the full Jacobian.
        sol2 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             linsolver='dense')
        # Use the banded Jacobian.
        sol3 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             jacfn=bjac1_rows, lband=2, uband=1, linsolver='band')

        # Use the banded Jacobian.
        sol4 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             jacfn=bjac2_rows, lband=1, uband=1, linsolver='band')

        # Use the banded Jacobian.
        sol5 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             lband=2, uband=1, linsolver='band')

        # Use the banded Jacobian.
        sol6 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             lband=1, uband=1, linsolver='band')
        # Use the diag Jacobian.
        sol7 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             linsolver='diag')

        #use lapack versions:
        if TEST_LAPACK:
            # Use the full Jacobian.
            sol2a = odeint(func, t, y0,
                                 atol=1e-13, rtol=1e-11, max_steps=10000,
                                 linsolver='lapackdense')
            # Use the banded Jacobian.
            sol3a = odeint(func, t, y0,
                                 atol=1e-13, rtol=1e-11, max_steps=10000,
                                 jacfn=bjac1_rows, lband=2, uband=1, linsolver='lapackband')

            # Use the banded Jacobian.
            sol4a = odeint(func, t, y0,
                                 atol=1e-13, rtol=1e-11, max_steps=10000,
                                 jacfn=bjac2_rows, lband=1, uband=1, linsolver='lapackband')

            # Use the banded Jacobian.
            sol5a = odeint(func, t, y0,
                                 atol=1e-13, rtol=1e-11, max_steps=10000,
                                 lband=2, uband=1, linsolver='lapackband')

            # Use the banded Jacobian.
            sol6a = odeint(func, t, y0,
                                 atol=1e-13, rtol=1e-11, max_steps=10000,
                                 lband=1, uband=1, linsolver='lapackband')

        #finish with some other solvers
        sol10 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             linsolver='spgmr')
        sol11 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             linsolver='spbcgs')
        sol12 = odeint(func, t, y0,
                             atol=1e-13, rtol=1e-11, max_steps=10000,
                             linsolver='sptfqmr')

        assert_allclose(sol1.values.y, sol2.values.y, atol=1e-12, err_msg="sol1 != sol2")
        assert_allclose(sol1.values.y, sol3.values.y, atol=1e-12, err_msg="sol1 != sol3")
        assert_allclose(sol1.values.y, sol4.values.y, atol=1e-12, err_msg="sol1 != sol4")
        assert_allclose(sol1.values.y, sol5.values.y, atol=1e-12, err_msg="sol1 != sol5")
        assert_allclose(sol1.values.y, sol6.values.y, atol=1e-12, err_msg="sol1 != sol6")
        assert_allclose(sol1.values.y, sol7.values.y, atol=1e-12, err_msg="sol1 != sol7")
        assert_allclose(sol1.values.y, sol10.values.y, atol=1e-12, err_msg="sol1 != sol10")
        assert_allclose(sol1.values.y, sol11.values.y, atol=1e-12, err_msg="sol1 != sol11")
        assert_allclose(sol1.values.y, sol12.values.y, atol=1e-12, err_msg="sol1 != sol12")

        if TEST_LAPACK:
>           assert_allclose(sol1.values.y, sol2a.values.y, atol=1e-12, err_msg="sol1 != sol2a")
E           AssertionError:
E           Not equal to tolerance rtol=1e-07, atol=1e-12
E           sol1 != sol2a
E           (shapes (4, 4), (1, 4) mismatch)
E            x: array([[1.000000e+00, 1.000000e+00, 1.000000e+00, 1.000000e+00],
E                  [3.149379e-10, 6.389274e-06, 1.199541e-04, 7.440796e-03],
E                  [3.337533e-13, 6.808093e-09, 5.058055e-07, 5.041742e-05],
E                  [3.850652e-25, 7.855459e-21, 5.895533e-19, 5.900678e-17]])
E            y: array([[1., 1., 1., 1.]])

test_odeint.py:373: AssertionError
----------------------------- Captured stderr call -----------------------------

[CVODE ERROR]  CVode
  At t = 0, the setup routine failed in an unrecoverable manner.


[CVODE ERROR]  CVode
  At t = 0, the setup routine failed in an unrecoverable manner.


[CVODE ERROR]  CVode
  At t = 0, the setup routine failed in an unrecoverable manner.


[CVODE ERROR]  CVode
  At t = 0, the setup routine failed in an unrecoverable manner.


[CVODE ERROR]  CVode
  At t = 0, the setup routine failed in an unrecoverable manner.

=============================== warnings summary ===============================
test_dae.py::TestDae::test_ida_old_api
test_dae.py::TestDae::test_ida_old_api
test_dae.py::TestDae::test_ida_old_api
  /nix/store/zr1yaxwiprrpgxa3caf76iy4fzjblr26-python3.7-scikits.odes-2.4.0/lib/python3.7/site-packages/scikits/odes/dae.py:389: DeprecationWarning: Old api is deprecated, move to new api
    return self._integrator.init_step(t0, y0, yp0, y_ic0_retn, yp_ic0_retn)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=============== 1 failed, 80 passed, 3 warnings in 1.36 seconds ================
 ** On entry to DGETRF parameter number  1 had an illegal value
 ** On entry to DGBTRF  parameter number  1 had an illegal value
 ** On entry to DGBTRF  parameter number  1 had an illegal value
 ** On entry to DGBTRF  parameter number  1 had an illegal value
 ** On entry to DGBTRF  parameter number  1 had an illegal value
builder for '/nix/store/zx1w1rm5b8flkjsjd90nzxcg1hyznjv9-python3.7-scikits.odes-2.4.0.drv' failed with exit code 1
error: build of '/nix/store/zx1w1rm5b8flkjsjd90nzxcg1hyznjv9-python3.7-scikits.odes-2.4.0.drv' failed
```
