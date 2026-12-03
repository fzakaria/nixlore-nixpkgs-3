From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: 10.9 -> 10.10
Date: Thu, 03 Dec 2026 13:37:36 +0000
Message-ID: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
In-Reply-To: <597062@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062/commits/0884539c787465c4fcb32305d9386c29d09f8c15
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/sage/patches/bad-perm_gps-tests.patch  |  22 ++
 .../sa/sage/patches/faster-flint.patch        |  22 --
 ...l-directly-for-ntl-cython-extensions.patch |  32 --
 .../sage/patches/remove-pyi-references.patch  | 347 ++++++++++++++++++
 .../sagedoc-silence-formatting-warnings.patch |  14 -
 .../patches/sagedoc-standalone-meson.patch    |  57 ++-
 .../sage/patches/scipy-1_18-workaround.patch  |  13 -
 .../sa/sage/patches/sympow-cache.patch        |   8 +-
 pkgs/by-name/sa/sage/sage-env.nix             |   2 +
 pkgs/by-name/sa/sage/sage-src.nix             | 120 ++----
 pkgs/by-name/sa/sage/sage-tests.nix           |   1 +
 pkgs/by-name/sa/sage/sage-with-env.nix        |   2 +
 pkgs/by-name/sa/sage/sagedoc.nix              |   3 +-
 pkgs/by-name/sa/sage/sagelib.nix              |   2 +
 14 files changed, 454 insertions(+), 191 deletions(-)
 create mode 100644 pkgs/by-name/sa/sage/patches/bad-perm_gps-tests.patch
 delete mode 100644 pkgs/by-name/sa/sage/patches/faster-flint.patch
 delete mode 100644 pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch
 create mode 100644 pkgs/by-name/sa/sage/patches/remove-pyi-references.patch
 delete mode 100644 pkgs/by-name/sa/sage/patches/sagedoc-silence-formatting-warnings.patch
 delete mode 100644 pkgs/by-name/sa/sage/patches/scipy-1_18-workaround.patch

diff --git a/pkgs/by-name/sa/sage/patches/bad-perm_gps-tests.patch b/pkgs/by-name/sa/sage/patches/bad-perm_gps-tests.patch
new file mode 100644
index 000000000000..866b52bd44b0
--- /dev/null
+++ b/pkgs/by-name/sa/sage/patches/bad-perm_gps-tests.patch
@@ -0,0 +1,22 @@
+diff --git a/src/sage/groups/perm_gps/partn_ref/data_structures.pyx b/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
+index 6ce3185f883..adfeee58888 100644
+--- a/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
++++ b/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
+@@ -1337,7 +1337,7 @@ def SC_test_list_perms(list L, int n, int limit, bint gap, bint limit_complain,
+         ....:         shuffle(perm)
+         ....:         perms.append(perm)
+         ....:     SC_test_list_perms(perms, n, limit, gap, 0, contains)
+-        sage: for n in range(4,9):              # long time
++        sage: for n in range(4,9):              # known bug (see :issue:`32187`), not tested
+         ....:     test_stab_chain_fns_4(n, 1, 1, 0)
+         ....:     test_stab_chain_fns_4(n, 2, 1, 0)
+         ....:     test_stab_chain_fns_4(n, 2, 1, 0)
+@@ -1349,7 +1349,7 @@ def SC_test_list_perms(list L, int n, int limit, bint gap, bint limit_complain,
+         ....:     for j in range(6):
+         ....:         test_stab_chain_fns_4(n, 2, 0, 1)
+         ....:     test_stab_chain_fns_4(n, 3, 0, 1)
+-        sage: for n in range(4,8):              # long time
++        sage: for n in range(4,8):              # known bug (see :issue:`32187`), not tested
+         ....:     test_stab_chain_fns_4(n, 1, 1, 1)
+         ....:     test_stab_chain_fns_4(n, 2, 1, 1)
+         ....:     test_stab_chain_fns_4(n, 2, 1, 1)
diff --git a/pkgs/by-name/sa/sage/patches/faster-flint.patch b/pkgs/by-name/sa/sage/patches/faster-flint.patch
deleted file mode 100644
index dc47bd509e83..000000000000
--- a/pkgs/by-name/sa/sage/patches/faster-flint.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx b/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx
-index 191667c0d8d..8dff6c52aa0 100644
---- a/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx
-+++ b/src/sage/rings/polynomial/multi_polynomial_libsingular.pyx
-@@ -4659,7 +4659,7 @@ cdef class MPolynomial_libsingular(MPolynomial_libsingular_base):
-         Ensure interrupt does not make the internal state inconsistent::
- 
-             sage: R.<x,y,z> = QQ[]
--            sage: n = 11  # chosen so that the computation takes > 1 second but not excessively long.
-+            sage: n = 12  # chosen so that the computation takes > 1 second but not excessively long.
-             ....: # when Singular improves the algorithm or hardware gets faster, increase n.
-             sage: alarm(0.5); h = (x^2^n-y^2^n).factor()
-             Traceback (most recent call last):
-@@ -4671,7 +4671,7 @@ cdef class MPolynomial_libsingular(MPolynomial_libsingular_base):
-             AlarmInterrupt
-             sage: h = (x^2^n-y^2^n).factor()
-             sage: h
--            (x - y) * (x + y) * (x^2 + y^2) * (x^4 + y^4) * (x^8 + y^8) * (x^16 + y^16) * (x^32 + y^32) * (x^64 + y^64) * (x^128 + y^128) * (x^256 + y^256) * (x^512 + y^512) * (x^1024 + y^1024)
-+            (x - y) * (x + y) * (x^2 + y^2) * (x^4 + y^4) * (x^8 + y^8) * (x^16 + y^16) * (x^32 + y^32) * (x^64 + y^64) * (x^128 + y^128) * (x^256 + y^256) * (x^512 + y^512) * (x^1024 + y^1024) * (x^2048 + y^2048)
-         """
-         cdef ring *_ring = self._parent_ring
-         cdef intvec *iv
diff --git a/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch b/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch
deleted file mode 100644
index 9fc2d09b22f8..000000000000
--- a/pkgs/by-name/sa/sage/patches/link-ntl-directly-for-ntl-cython-extensions.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/src/sage/libs/eclib/meson.build b/src/sage/libs/eclib/meson.build
-index 03eeac28d34..5e67b0e7f1c 100644
---- a/src/sage/libs/eclib/meson.build
-+++ b/src/sage/libs/eclib/meson.build
-@@ -22,7 +22,7 @@ foreach name, pyx : extension_data_cpp
-     install: true,
-     override_options: ['cython_language=cpp'],
-     include_directories: [inc_cpython, inc_ext, inc_flint, inc_ntl, inc_rings],
--    dependencies: [py_dep, cysignals, ec, ecl, flint, gmp],
-+    dependencies: [py_dep, cysignals, ec, ecl, flint, gmp, ntl],
-   )
- endforeach
-
-diff --git a/src/sage/rings/polynomial/meson.build b/src/sage/rings/polynomial/meson.build
-index 5c2aaf2ae0a..2e7c574c33d 100644
---- a/src/sage/rings/polynomial/meson.build
-+++ b/src/sage/rings/polynomial/meson.build
-@@ -196,11 +196,11 @@ foreach name, pyx : extension_data_cpp
-   elif name == 'plural'
-     deps += [singular]
-   elif name == 'polynomial_zz_pex'
--    deps += [cypari2]
-+    deps += [cypari2, ntl]
-   elif name == 'polynomial_integer_dense_ntl' or name == 'polynomial_modn_dense_ntl'
--    deps += [cypari2]
-+    deps += [cypari2, ntl]
-   elif name == 'polynomial_gf2x'
--    deps += [cypari2]
-+    deps += [cypari2, ntl]
-   elif name == 'evaluation_ntl'
-     deps += [ntl, mpfr, mpfi]    # Runtime dependencies
-   endif
diff --git a/pkgs/by-name/sa/sage/patches/remove-pyi-references.patch b/pkgs/by-name/sa/sage/patches/remove-pyi-references.patch
new file mode 100644
index 000000000000..d33b075e1570
--- /dev/null
+++ b/pkgs/by-name/sa/sage/patches/remove-pyi-references.patch
@@ -0,0 +1,347 @@
+commit 27edd6fe890decc1768f726e6a90975dc7cb1917
+Author: coolcuber <rpgeorg@clemson.edu>
+Date:   Mon Nov 30 22:43:17 2026 -0500
+
+    Revert "Add *.pyi files to the meson.build files"
+    
+    This reverts commit 08e77b25c55d55a26fb8c33deef43ec53d1e6660.
+
+diff --git a/src/sage/algebras/meson.build b/src/sage/algebras/meson.build
+index 3783233c25b..3ea2e21c30f 100644
+--- a/src/sage/algebras/meson.build
++++ b/src/sage/algebras/meson.build
+@@ -8,13 +8,11 @@ py.install_sources(
+   'cellular_basis.py',
+   'clifford_algebra.py',
+   'clifford_algebra_element.pxd',
+-  'clifford_algebra_element.pyi',
+   'clifford_algebra_element.pyx',
+   'cluster_algebra.py',
+   'commutative_dga.py',
+   'down_up_algebra.py',
+   'exterior_algebra_groebner.pxd',
+-  'exterior_algebra_groebner.pyi',
+   'exterior_algebra_groebner.pyx',
+   'finite_gca.py',
+   'free_algebra.py',
+diff --git a/src/sage/arith/meson.build b/src/sage/arith/meson.build
+index 0acfef99750..335ac643b80 100644
+--- a/src/sage/arith/meson.build
++++ b/src/sage/arith/meson.build
+@@ -3,7 +3,6 @@ py.install_sources(
+   'all.py',
+   'constants.pxd',
+   'functions.pxd',
+-  'functions.pyi',
+   'functions.pyx',
+   'long.pxd',
+   'misc.py',
+@@ -14,7 +13,6 @@ py.install_sources(
+   'power.pxd',
+   'power.pyx',
+   'rational_reconstruction.pxd',
+-  'rational_reconstruction.pyi',
+   'rational_reconstruction.pyx',
+   'srange.pyx',
+   subdir: 'sage/arith',
+diff --git a/src/sage/categories/meson.build b/src/sage/categories/meson.build
+index 76ed719e7ac..09b72cacdec 100644
+--- a/src/sage/categories/meson.build
++++ b/src/sage/categories/meson.build
+@@ -142,7 +142,6 @@ py.install_sources(
+   'magmatic_algebras.py',
+   'manifolds.py',
+   'map.pxd',
+-  'map.pyi',
+   'map.pyx',
+   'matrix_algebras.py',
+   'metric_spaces.py',
+diff --git a/src/sage/misc/meson.build b/src/sage/misc/meson.build
+index 0362ecd26ed..e56df568eb2 100644
+--- a/src/sage/misc/meson.build
++++ b/src/sage/misc/meson.build
+@@ -1,28 +1,21 @@
+ py.install_sources(
+   '__init__.py',
+   'abstract_method.py',
+-  'abstract_method.pyi',
+   'all.py',
+   'allocator.pxd',
+-  'allocator.pyi',
+   'allocator.pyx',
+   'banner.py',
+   'benchmark.py',
+   'binary_tree.pxd',
+-  'binary_tree.pyi',
+   'binary_tree.pyx',
+   'bindable_class.py',
+-  'c3.pyi',
+   'c3.pyx',
+   'c3_controlled.pxd',
+   'c3_controlled.pyx',
+   'cachefunc.pxd',
+-  'cachefunc.pyi',
+   'cachefunc.pyx',
+   'call.py',
+-  'callable_dict.pyi',
+   'callable_dict.pyx',
+-  'citation.pyi',
+   'citation.pyx',
+   'classcall_metaclass.pxd',
+   'classcall_metaclass.pyx',
+@@ -56,7 +49,6 @@ py.install_sources(
+   'latex.py',
+   'latex_macros.py',
+   'latex_standalone.py',
+-  'lazy_attribute.pyi',
+   'lazy_attribute.pyx',
+   'lazy_format.py',
+   'lazy_import.pxd',
+diff --git a/src/sage/rings/function_field/meson.build b/src/sage/rings/function_field/meson.build
+index 07d3f71312b..dd960b0831c 100644
+--- a/src/sage/rings/function_field/meson.build
++++ b/src/sage/rings/function_field/meson.build
+@@ -8,18 +8,14 @@ py.install_sources(
+   'differential.py',
+   'divisor.py',
+   'element.pxd',
+-  'element.pyi',
+   'element.pyx',
+-  'element_polymod.pyi',
+   'element_polymod.pyx',
+-  'element_rational.pyi',
+   'element_rational.pyx',
+   'extensions.py',
+   'function_field.py',
+   'function_field_polymod.py',
+   'function_field_rational.py',
+   'function_field_test.py',
+-  'hermite_form_polynomial.pyi',
+   'hermite_form_polynomial.pyx',
+   'ideal.py',
+   'ideal_polymod.py',
+diff --git a/src/sage/rings/meson.build b/src/sage/rings/meson.build
+index 01c9d7de873..ec65cf584b5 100644
+--- a/src/sage/rings/meson.build
++++ b/src/sage/rings/meson.build
+@@ -1,13 +1,10 @@
+ py.install_sources(
+   '__init__.py',
+   'abc.pxd',
+-  'abc.pyi',
+   'abc.pyx',
+   'algebraic_closure_finite_field.py',
+   'all.py',
+-  'bernmm.pyi',
+   'bernmm.pyx',
+-  'bernoulli_mod_p.pyi',
+   'bernoulli_mod_p.pyx',
+   'big_oh.py',
+   'cc.py',
+@@ -15,41 +12,29 @@ py.install_sources(
+   'cif.py',
+   'commutative_algebra.py',
+   'complex_arb.pxd',
+-  'complex_arb.pyi',
+   'complex_arb.pyx',
+   'complex_conversion.pxd',
+-  'complex_conversion.pyi',
+   'complex_conversion.pyx',
+   'complex_double.pxd',
+-  'complex_double.pyi',
+   'complex_double.pyx',
+   'complex_interval.pxd',
+-  'complex_interval.pyi',
+   'complex_interval.pyx',
+   'complex_interval_field.py',
+   'complex_mpc.pxd',
+-  'complex_mpc.pyi',
+   'complex_mpc.pyx',
+   'complex_mpfr.pxd',
+-  'complex_mpfr.pyi',
+   'complex_mpfr.pyx',
+   'continued_fraction.py',
+   'continued_fraction_gosper.py',
+   'derivation.py',
+-  'factorint.pyi',
+   'factorint.pyx',
+-  'factorint_flint.pyi',
+   'factorint_flint.pyx',
+-  'factorint_pari.pyi',
+   'factorint_pari.pyx',
+   'fast_arith.pxd',
+-  'fast_arith.pyi',
+   'fast_arith.pyx',
+   'fraction_field.py',
+   'fraction_field_FpT.pxd',
+-  'fraction_field_FpT.pyi',
+   'fraction_field_FpT.pyx',
+-  'fraction_field_element.pyi',
+   'fraction_field_element.pyx',
+   'generic.py',
+   'homset.py',
+@@ -58,18 +43,13 @@ py.install_sources(
+   'imaginary_unit.py',
+   'infinity.py',
+   'integer.pxd',
+-  'integer.pyi',
+   'integer.pyx',
+   'integer_fake.h',
+   'integer_fake.pxd',
+-  'integer_fake.pyi',
+   'integer_ring.pxd',
+-  'integer_ring.pyi',
+   'integer_ring.pyx',
+-  'khuri_makdisi.pyi',
+   'laurent_series_ring.py',
+   'laurent_series_ring_element.pxd',
+-  'laurent_series_ring_element.pyi',
+   'laurent_series_ring_element.pyx',
+   'lazy_series.py',
+   'lazy_series_ring.py',
+@@ -77,7 +57,6 @@ py.install_sources(
+   'localization.py',
+   'monomials.py',
+   'morphism.pxd',
+-  'morphism.pyi',
+   'morphism.pyx',
+   'multi_power_series_ring.py',
+   'multi_power_series_ring_element.py',
+@@ -118,7 +97,6 @@ py.install_sources(
+   'real_mpfr.pxd',
+   'real_mpfr.pyx',
+   'ring.pxd',
+-  'ring.pyi',
+   'ring.pyx',
+   'ring_extension.pxd',
+   'ring_extension.pyx',
+diff --git a/src/sage/rings/number_field/meson.build b/src/sage/rings/number_field/meson.build
+index b82a9b2aff1..6a2d77e7d14 100644
+--- a/src/sage/rings/number_field/meson.build
++++ b/src/sage/rings/number_field/meson.build
+@@ -10,7 +10,6 @@ py.install_sources(
+   'morphism.py',
+   'number_field.py',
+   'number_field_base.pxd',
+-  'number_field_base.pyi',
+   'number_field_base.pyx',
+   'number_field_element.pxd',
+   'number_field_element.pyx',
+diff --git a/src/sage/structure/meson.build b/src/sage/structure/meson.build
+index d108e832f71..2755a975df1 100644
+--- a/src/sage/structure/meson.build
++++ b/src/sage/structure/meson.build
+@@ -2,19 +2,15 @@ py.install_sources(
+   '__init__.py',
+   'all.py',
+   'category_object.pxd',
+-  'category_object.pyi',
+   'category_object.pyx',
+   'coerce.pxd',
+   'coerce.pyx',
+   'coerce_actions.pxd',
+-  'coerce_actions.pyi',
+   'coerce_actions.pyx',
+   'coerce_dict.pxd',
+-  'coerce_dict.pyi',
+   'coerce_dict.pyx',
+   'coerce_exceptions.py',
+   'coerce_maps.pxd',
+-  'coerce_maps.pyi',
+   'coerce_maps.pyx',
+   'debug_options.pxd',
+   'debug_options.pyx',
+@@ -22,7 +18,6 @@ py.install_sources(
+   'element.pxd',
+   'element.pyx',
+   'element_wrapper.pxd',
+-  'element_wrapper.pyi',
+   'element_wrapper.pyx',
+   'factorization.py',
+   'factorization_integer.py',
+@@ -37,18 +32,14 @@ py.install_sources(
+   'list_clone_timings.py',
+   'list_clone_timings_cy.pyx',
+   'mutability.pxd',
+-  'mutability.pyi',
+   'mutability.pyx',
+   'nonexact.py',
+   'parent.pxd',
+-  'parent.pyi',
+   'parent.pyx',
+-  'parent_gens.pyi',
+   'parent_gens.pyx',
+   'richcmp.pxd',
+   'richcmp.pyx',
+   'sage_object.pxd',
+-  'sage_object.pyi',
+   'sage_object.pyx',
+   'sage_object_test.py',
+   'sequence.py',
+diff --git a/src/sage/symbolic/meson.build b/src/sage/symbolic/meson.build
+index 9889c188cbc..e0603f9ba60 100644
+--- a/src/sage/symbolic/meson.build
++++ b/src/sage/symbolic/meson.build
+@@ -7,34 +7,23 @@ py.install_sources(
+   'assumptions.py',
+   'benchmark.py',
+   'callable.py',
+-  'callable.pyi',
+-  'comparison_impl.pyi',
+   'complexity_measures.py',
+   'constants.py',
+-  'constants_c_impl.pyi',
+   'expression.pxd',
+   'expression.pyx',
+   'expression_conversion_algebraic.py',
+   'expression_conversion_sympy.py',
+   'expression_conversions.py',
+   'function.pxd',
+-  'function.pyi',
+   'function.pyx',
+   'function_factory.py',
+-  'function_factory.pyi',
+-  'getitem_impl.pyi',
+   'maxima_wrapper.py',
+   'operators.py',
+-  'operators.pyi',
+-  'pynac_constant_impl.pyi',
+-  'pynac_function_impl.pyi',
+   'pynac_wrap.h',
+   'random_tests.py',
+   'relation.py',
+   'ring.pxd',
+-  'ring.pyi',
+   'ring.pyx',
+-  'series_impl.pyi',
+   'subring.py',
+   'symbols.py',
+   'tests.py',
+@@ -42,7 +31,10 @@ py.install_sources(
+   subdir: 'sage/symbolic',
+ )
+ 
+-extension_data = {'function': files('function.pyx'), 'ring': files('ring.pyx')}
++extension_data = {
++  'function': files('function.pyx'),
++  'ring': files('ring.pyx'),
++}
+ 
+ foreach name, pyx : extension_data
+   py.extension_module(
+diff --git a/tools/update-meson.py b/tools/update-meson.py
+index 8c726bf3221..0edf56923dc 100755
+--- a/tools/update-meson.py
++++ b/tools/update-meson.py
+@@ -96,10 +96,7 @@ def update_python_sources(self: Rewriter, visitor: AstPython) -> None:
+ 
+         folder = Path(target.filename).parent
+         python_files = sorted(
+-            list(folder.glob("*.py"))
+-            + list(folder.glob('*.pxd'))
+-            + list(folder.glob('*.pyx'))
+-            + list(folder.glob('*.pyi'))
++            list(folder.glob("*.py")) + list(folder.glob('*.pxd')) + list(folder.glob('*.pyx'))
+         )  # + list(folder.glob('*.pxd')) + list(folder.glob('*.h')))
+ 
+         to_append: list[StringNode] = []
diff --git a/pkgs/by-name/sa/sage/patches/sagedoc-silence-formatting-warnings.patch b/pkgs/by-name/sa/sage/patches/sagedoc-silence-formatting-warnings.patch
deleted file mode 100644
index 49361f86f5fd..000000000000
--- a/pkgs/by-name/sa/sage/patches/sagedoc-silence-formatting-warnings.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/sage_docbuild/sphinxbuild.py b/src/sage_docbuild/sphinxbuild.py
-index 62b2d3cb112..df4665982e8 100644
---- a/src/sage_docbuild/sphinxbuild.py
-+++ b/src/sage_docbuild/sphinxbuild.py
-@@ -107,7 +107,8 @@ class SageSphinxLogger():
-             re.compile('WARNING: Any IDs not assiend for figure node'),
-             re.compile('WARNING: .* is not referenced'),
-             re.compile('WARNING: Build finished'),
--            re.compile('WARNING: rST localisation for language .* not found')
-+            re.compile('WARNING: rST localisation for language .* not found'),
-+            re.compile('WARNING: error while formatting arguments for .*')
-         )
-         # The warning "unknown config value 'multidoc_first_pass'..."
-         # should only appear when building the documentation for a
diff --git a/pkgs/by-name/sa/sage/patches/sagedoc-standalone-meson.patch b/pkgs/by-name/sa/sage/patches/sagedoc-standalone-meson.patch
index 29e309c60d2a..d8c87a0a56bb 100644
--- a/pkgs/by-name/sa/sage/patches/sagedoc-standalone-meson.patch
+++ b/pkgs/by-name/sa/sage/patches/sagedoc-standalone-meson.patch
@@ -1,3 +1,23 @@
+diff --git a/src/doc/en/reference/references/meson.build b/src/doc/en/reference/references/meson.build
+index 19a37ffdda6..daafa15cb89 100644
+--- a/src/doc/en/reference/references/meson.build
++++ b/src/doc/en/reference/references/meson.build
+@@ -2,11 +2,12 @@
+ # template.
+ reference_db = custom_target(
+   'reference_db',
+-  input: [src / 'doc/reference-database.rst', 'index.rst.in'],
++  input: [src / 'reference-database.rst', 'index.rst.in'],
+   output: 'index.rst',
+   command: [
+-    py,
+-    src / 'sage_docbuild/generate-references.py',
++    'sage',
++    '-python',
++    src / 'generate-references.py',
+     '@INPUT@',
+     '@OUTPUT@',
+   ],
 diff --git a/src/doc/en/reference/repl/meson.build b/src/doc/en/reference/repl/meson.build
 index eb492404897..9b162becf3b 100644
 --- a/src/doc/en/reference/repl/meson.build
@@ -14,7 +34,7 @@ index eb492404897..9b162becf3b 100644
 -  capture: true,
 -)
 diff --git a/src/doc/meson.build b/src/doc/meson.build
-index 1f33822cf5f..5ba1ab0397b 100644
+index d8530626dc1..cf25dca4249 100644
 --- a/src/doc/meson.build
 +++ b/src/doc/meson.build
 @@ -1,11 +1,21 @@
@@ -45,7 +65,7 @@ index 1f33822cf5f..5ba1ab0397b 100644
  sphinx_check = py_module.find_installation(required: false, modules: ['sphinx'])
  if not sphinx_check.found()
    warning(
-@@ -35,21 +45,17 @@ doc_bootstrap = custom_target(
+@@ -35,11 +45,11 @@ doc_bootstrap = custom_target(
    'bootstrap',
    output: ['autogen'],
    command: [
@@ -57,10 +77,10 @@ index 1f33822cf5f..5ba1ab0397b 100644
      meson.current_build_dir(),
    ],
 -  env: {'SAGE_ROOT': root},
--  # doc_src is not really a dependency of the bootstrap, but we want to make sure
--  # that all the source files are present before running the actual doc build
--  # so let's collect all source-related targets here.
--  depends: doc_src,
+   # doc_src is not really a dependency of the bootstrap, but we want to make sure
+   # that all the source files are present before running the actual doc build
+   # so let's collect all source-related targets here.
+@@ -47,9 +57,9 @@ doc_bootstrap = custom_target(
  )
  
  references = run_command(
@@ -72,19 +92,17 @@ index 1f33822cf5f..5ba1ab0397b 100644
      '--no-prune-empty-dirs',
      '--all-documents',
      'reference',
-@@ -71,10 +77,7 @@ foreach type : ['inventory', 'html', 'pdf']
-       short_ref = ref
+@@ -72,9 +82,6 @@ foreach type : ['inventory', 'html', 'pdf']
      endif
      deps = []
--    deps += doc_bootstrap
+     deps += doc_bootstrap
 -    if short_ref == 'repl'
 -      deps += doc_src_repl
 -    endif
-+    deps += doc_bootstrap
      if type == 'html' or type == 'pdf'
        deps += reference_inventory
      endif
-@@ -93,8 +96,8 @@ foreach type : ['inventory', 'html', 'pdf']
+@@ -93,8 +100,8 @@ foreach type : ['inventory', 'html', 'pdf']
        'doc-' + type + '-reference-' + short_ref,
        output: [type + short_ref],
        command: [
@@ -95,7 +113,7 @@ index 1f33822cf5f..5ba1ab0397b 100644
          '--no-prune-empty-dirs',
          '--no-pdf-links',
          ref,
-@@ -120,9 +123,9 @@ foreach type : ['inventory', 'html', 'pdf']
+@@ -120,9 +127,9 @@ foreach type : ['inventory', 'html', 'pdf']
  endforeach
  
  other_documents = run_command(
@@ -107,7 +125,18 @@ index 1f33822cf5f..5ba1ab0397b 100644
      '--no-prune-empty-dirs',
      '--all-documents',
      'all',
-@@ -140,8 +143,8 @@ foreach type : ['html', 'pdf']
+@@ -139,8 +146,8 @@ foreach doc : other_documents.splitlines()
+       'doc-inventory-other-' + short_doc,
+       output: ['inventory' + short_doc],
+       command: [
+-        py,
+-        src / 'build-docs.py',
++        'sage',
++        '--docbuild',
+         '--no-prune-empty-dirs',
+         '--no-pdf-links',
+         doc,
+@@ -164,8 +171,8 @@ foreach type : ['html', 'pdf']
        'doc-' + type + '-other-' + short_doc,
        output: [type + short_doc],
        command: [
@@ -119,7 +148,7 @@ index 1f33822cf5f..5ba1ab0397b 100644
          '--no-pdf-links',
          doc,
 diff --git a/src/meson.build b/src/meson.build
-index 039cbbd1294..dfb82d980fb 100644
+index 7a3c66a287b..8e88ea747e0 100644
 --- a/src/meson.build
 +++ b/src/meson.build
 @@ -309,4 +309,3 @@ src = meson.current_source_dir()
diff --git a/pkgs/by-name/sa/sage/patches/scipy-1_18-workaround.patch b/pkgs/by-name/sa/sage/patches/scipy-1_18-workaround.patch
deleted file mode 100644
index 5c4c4454c54d..000000000000
--- a/pkgs/by-name/sa/sage/patches/scipy-1_18-workaround.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/sage/plot/plot3d/plot3d.py b/src/sage/plot/plot3d/plot3d.py
-index bdf15a85e9d..36580eeab6b 100644
---- a/src/sage/plot/plot3d/plot3d.py
-+++ b/src/sage/plot/plot3d/plot3d.py
-@@ -316,7 +316,7 @@ class _Coordinates:
-             ....: [ 0.16763356,  0.19993708,  0.31403568,  0.47359696, 0.55282422],
-             ....: [ 0.16763356,  0.25683223,  0.16649297,  0.10594339, 0.55282422]])
-             sage: import scipy.interpolate
--            sage: f=scipy.interpolate.RectBivariateSpline(v_phi,v_theta,m_r).ev
-+            sage: f=lambda *x: scipy.interpolate.RectBivariateSpline(v_phi,v_theta,m_r).ev(*x).item()
-             sage: spherical_plot3d(f,(0,2*pi),(0,pi))
-             Graphics3d Object
-         """
diff --git a/pkgs/by-name/sa/sage/patches/sympow-cache.patch b/pkgs/by-name/sa/sage/patches/sympow-cache.patch
index d71f3acbc706..7a6c2cf1f33d 100644
--- a/pkgs/by-name/sa/sage/patches/sympow-cache.patch
+++ b/pkgs/by-name/sa/sage/patches/sympow-cache.patch
@@ -1,16 +1,16 @@
 diff --git a/src/sage/lfunctions/sympow.py b/src/sage/lfunctions/sympow.py
-index 92cb01fd73..b123e6accc 100644
+index 8368b150eab..972c625882d 100644
 --- a/src/sage/lfunctions/sympow.py
 +++ b/src/sage/lfunctions/sympow.py
-@@ -50,6 +50,7 @@ from __future__ import print_function, absolute_import
+@@ -48,6 +48,7 @@ ACKNOWLEDGEMENT (from sympow readme):
  
  import os
  
 +from sage.env import DOT_SAGE
  from sage.structure.sage_object import SageObject
- from sage.misc.all import pager
+ from sage.misc.pager import pager
  from sage.misc.verbose import verbose
-@@ -78,7 +79,7 @@ class Sympow(SageObject):
+@@ -76,7 +77,7 @@ class Sympow(SageObject):
          """
          Used to call sympow with given args
          """
diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
index 33b135d65035..9f60c51e3807 100644
--- a/pkgs/by-name/sa/sage/sage-env.nix
+++ b/pkgs/by-name/sa/sage/sage-env.nix
@@ -19,6 +19,7 @@
   pkg-config,
   pari,
   gap,
+  highs,
   maxima,
   singular,
   fflas-ffpack,
@@ -78,6 +79,7 @@ let
       pkg-config
       pari
       gap
+      highs
       maxima.lisp-compiler
       maxima
       singular
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 8afdbaa14468..065280edf487 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -13,7 +13,7 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "10.9";
+  version = "10.10";
   pname = "sage-src";
 
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sagemath";
     repo = "sage";
     tag = finalAttrs.version;
-    hash = "sha256-8IBCQYdmL7ane7/WOoogArbwgqPDtL8ecz9GIzuEfOU=";
+    hash = "sha256-73lfOHk1Yx3b7BAS8xGK2zbvpDtWJSiufJcmTSy9U90=";
   };
 
   # The shipped scripts (e.g. build/bin/sage-site) use `#!/usr/bin/env bash`.
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   configure-src = fetchurl {
     # the hash below is the tagged commit's _parent_. it can also be found by looking for
     # the "configure" asset at https://github.com/sagemath/sage/releases/tag/${version}
-    url = "mirror://sageupstream/configure/configure-8592858fd4c0eb936cfa9ebf704d165f6b857617.tar.gz";
-    hash = "sha256-jakdc+4S/2uRooEaXMlNZpo01dVBumVp7HHHP4iZu0c=";
+    url = "mirror://sageupstream/configure/configure-3801b3c56c2b7de7b3e41ec990b80d40a52b46cd.tar.gz";
+    hash = "sha256-2QxWTK/H5u4E1heZDZNt6iXy3G3RxFvIn6pcToZPM4U=";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
@@ -52,30 +52,16 @@ stdenv.mkDerivation (finalAttrs: {
     # docbuild separately.
     ./patches/sagedoc-standalone-meson.patch
 
-    # Silence some warnings during docbuild. Imported from Arch.
-    ./patches/sagedoc-silence-formatting-warnings.patch
-
     # Revert https://github.com/sagemath/sage/pull/40520. It causes
     # "undefined symbol: cblas_ctrmv" errors.
     ./patches/revert-blas-mesonification.patch
 
-    # https://github.com/sagemath/sage/pull/42587
-    ./patches/link-ntl-directly-for-ntl-cython-extensions.patch
-
     # OutputBuffer.from_file chmods the bundled rich output example files,
     # which live in the (possibly read-only mounted) Nix store. Only
     # PermissionError was tolerated, so builders that mount store paths
     # read-only fail ~49 doctests with EROFS.
     # https://github.com/sagemath/sage/pull/43035
     ./patches/rich-output-read-only-store.patch
-
-    # https://github.com/sagemath/sage/pull/41637 causes problems when
-    # docbuilding.
-    (fetchpatch2 {
-      url = "https://github.com/sagemath/sage/commit/854ea0e546ee24ff09072ee77550b944b54f697c.patch?full_index=1";
-      revert = true;
-      hash = "sha256-j5evAmOtKEG4OVFb/w/SVY2vvP5BSkqHBDmnroh8XY0=";
-    })
   ]
   ++ lib.optionals (stdenv.cc.isClang) [
     # https://github.com/NixOS/nixpkgs/pull/264126
@@ -97,28 +83,14 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/sagemath/sage/issues/42473
     ./patches/lower-sleep2-test-threshold.patch
 
-    # https://github.com/sagemath/sage/pull/42611
-    ./patches/faster-flint.patch
-
-    # https://github.com/sagemath/sage/pull/41954, landed in 10.10.beta0
-    (fetchpatch2 {
-      name = "gap-element-stability.patch";
-      url = "https://github.com/sagemath/sage/commit/11da83dd3666c2509288a828c54eb0273ee0cf50.patch?full_index=1";
-      hash = "sha256-CjZyeUJVIevDaStLs+9BMT9JlISEdRw3TyTIso/BXi0=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42009, landed in 10.10.beta0
-    (fetchpatch2 {
-      name = "gap-root-paths.patch";
-      url = "https://github.com/sagemath/sage/commit/24c9605a770b2419cd401bf6c8780bb4be923244.patch?full_index=1";
-      hash = "sha256-68w2HWLR6mb13BWi5Fb6SfPAqPbdJrns0l5T6SoMqNI=";
-    })
+    # https://github.com/sagemath/sage/issues/32187
+    # https://github.com/sagemath/sage/issues/37248
+    ./patches/bad-perm_gps-tests.patch
 
-    # https://github.com/sagemath/sage/pull/42612
+    # https://github.com/sagemath/sage/pull/42910
     (fetchpatch2 {
-      name = "relax-svd-doctest-tolerance.patch";
-      url = "https://github.com/sagemath/sage/commit/8f7b7299c985f74179555b2c7a0dad8a741bf879.patch?full_index=1";
-      hash = "sha256-9o0t5n3oWt/NmQTRlDsad5g8g7FhSYpAV62BMvY+w2Q=";
+      url = "https://github.com/sagemath/sage/commit/01c1e152abadd42e13f781cd4f43f8d92395f0f0.patch?full_index=1";
+      hash = "sha256-9gz9C9/vtYtU4cDGdqepfqgc01463xxoR1UiyNdRP1A=";
     })
   ];
 
@@ -129,61 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
   # should come from or be proposed to upstream. This list will probably never
   # be empty since dependencies update all the time.
   packageUpgradePatches = [
-    # https://github.com/sagemath/sage/pull/42089, landed in 10.10.beta0
-    (fetchpatch2 {
-      name = "flint-3.5.0-update.patch";
-      url = "https://github.com/sagemath/sage/commit/f1cf1552c2c7636fa069fbc47c5bfc937753f7b2.patch?full_index=1";
-      hash = "sha256-Z3SU6cSCnnaTZLcTh0LNb672HyBqhBd6+iYUEeK1cGQ=";
-    })
-
-    # https://github.com/sagemath/sage/pull/40679, rebased by void linux
-    (fetchpatch2 {
-      name = "maxima-5.49-update.patch";
-      url = "https://raw.githubusercontent.com/void-linux/void-packages/f8951eacbdc6538af3330d17d5587a0c208ab349/srcpkgs/sagemath/patches/40679-Update_to_maxima_5.49.patch";
-      hash = "sha256-n6YSVNomLM7f5kRAGzhijag8QnlXxKJz9RHFLVtZpdk=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42384, landed in 10.10.beta4
-    (fetchpatch2 {
-      name = "matplotlib-3.11-update.patch";
-      url = "https://github.com/sagemath/sage/commit/3d3a04bbfb66dc1141afadbfaefa01dff8749761.patch?full_index=1";
-      hash = "sha256-LlEblRKlPPmvSU26LmT6DTxFElvhA9SBkrU3xeIFZu4=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42437, landed in 10.10.beta5
-    (fetchpatch2 {
-      name = "numpy-2.5-update.patch";
-      url = "https://github.com/sagemath/sage/commit/3e709448881442c133047f2993db39d855c70bd8.patch?full_index=1";
-      hash = "sha256-8vxIYG6yhCBML9vioJhAjBgTeCCGmdfk7qAtEEQnK/g=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42465, landed in 10.10.beta5
-    (fetchpatch2 {
-      name = "scipy-1.18-update.patch";
-      url = "https://github.com/sagemath/sage/commit/926f32aab22f81ddb9fda874a20fee84c7bfacc3.patch?full_index=1";
-      hash = "sha256-EMn/fr5WlRQtFj5GHo02kczasmKaiqFfRSVZo2uvOPI=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42480, landed in 10.10.beta5
-    (fetchpatch2 {
-      name = "gfan-0_8-doctest-order.patch";
-      url = "https://github.com/sagemath/sage/commit/7ee0e41ce28f2c52b2ecb1041032e605af4ce0cc.patch?full_index=1";
-      hash = "sha256-msXUEbeO2rbP5m+EV8WmX6i8oQIfRLWEDGbIdz//lek=";
-    })
-
-    # https://github.com/sagemath/sage/pull/42742, landed in 10.10.rc0
+    # fix highs doctests (see https://github.com/sagemath/sage/pull/43151)
     (fetchpatch2 {
-      name = "cython-3.3-update.patch";
-      url = "https://github.com/sagemath/sage/commit/0c6f9825c5347cd8b455928950a1336fe7f630f2.patch?full_index=1";
-      # only reverts a cython version constraint that 10.9 does not have
-      excludes = [ "pyproject.toml" ];
-      hash = "sha256-br8WpGWNsYTrZ1lSkaKqnDNusBQ1SDCStBNSiXrptME=";
+      url = "https://github.com/sagemath/sage/commit/e23727644b5eb7cb90117afe39b6bdd6c0ce20d3.patch?full_index=1";
+      hash = "sha256-ASfkjYZfu4zDOGDw+xnJpon6Qnwq8as5txQ6l2B8tmU=";
     })
 
-    # work around https://github.com/scipy/scipy/issues/25471, which is
-    # fixed as part of SciPy 1.18.1.
-    ./patches/scipy-1_18-workaround.patch
-
     # https://github.com/sagemath/sage/pull/42835, landed in 11.0.beta0
     (fetchpatch2 {
       name = "networkx-3.7-update.patch";
@@ -204,6 +127,14 @@ stdenv.mkDerivation (finalAttrs: {
   dontCheckForBrokenSymlinks = true;
 
   postPatch = ''
+    # this script has an assertion that assumes it can create an "upstream"
+    # subdirectory in the sage source directory, which won't work for us
+    sed -i '/assert/d' build/sage_bootstrap/env.py
+
+    # https://github.com/sagemath/sage/issues/40784
+    substituteInPlace src/sage/schemes/elliptic_curves/gp_simon.py \
+      --replace-fail '(0, 2, [])' '...'
+
     # Make sure sage can at least be imported without setting any environment
     # variables. It won't be close to feature complete though.
     sed -i \
@@ -229,6 +160,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     tar xzf ${finalAttrs.configure-src}
     rm configure
+    # meson.build generates these __init__.py files in the source tree at
+    # configure time
+    initFiles=$(sed -n "s|^  '\(src/.*/__init__\.py\)',\$|\1|p" meson.build)
+    if [ -z "$initFiles" ]; then
+      echo 'no __init__.py list found in meson.build' >&2; exit 1
+    fi
+    for f in $initFiles; do
+      echo '# Here so that cython creates the correct module name' > "$f"
+    done
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/sa/sage/sage-tests.nix b/pkgs/by-name/sa/sage/sage-tests.nix
index 669730f46c82..c393a6d3f85b 100644
--- a/pkgs/by-name/sa/sage/sage-tests.nix
+++ b/pkgs/by-name/sa/sage/sage-tests.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation {
   # allow singular tests to pass in darwin sandbox
   __darwinAllowLocalNetworking = true;
   doInstallCheck = true;
+
   installCheckPhase = ''
     export HOME="$TMPDIR/sage-home"
     mkdir -p "$HOME"
diff --git a/pkgs/by-name/sa/sage/sage-with-env.nix b/pkgs/by-name/sa/sage/sage-with-env.nix
index 44d2c62c4426..0dc11b1ddcd5 100644
--- a/pkgs/by-name/sa/sage/sage-with-env.nix
+++ b/pkgs/by-name/sa/sage/sage-with-env.nix
@@ -9,6 +9,7 @@
   singular,
   gap,
   giac,
+  highs,
   maxima,
   pari,
   gmp,
@@ -36,6 +37,7 @@ let
     three
     giac
     gap
+    highs
     pari
     gmp
     gfan
diff --git a/pkgs/by-name/sa/sage/sagedoc.nix b/pkgs/by-name/sa/sage/sagedoc.nix
index ee9f06e72555..243fe577f0a8 100644
--- a/pkgs/by-name/sa/sage/sagedoc.nix
+++ b/pkgs/by-name/sa/sage/sagedoc.nix
@@ -28,8 +28,7 @@ stdenv.mkDerivation rec {
     # Tools needed for meson to run the bootstrap script
     cp -r "${src}/tools/bootstrap-docs.py" "$SAGE_DOC_SRC_OVERRIDE"
     cp -r "${src}/build/sage_bootstrap" "$SAGE_DOC_SRC_OVERRIDE"
-    chmod -R 755 "$SAGE_DOC_SRC_OVERRIDE/sage_bootstrap/env.py"
-    sed "/assert/d" "${src}/build/sage_bootstrap/env.py" > "$SAGE_DOC_SRC_OVERRIDE/sage_bootstrap/env.py"
+    cp -r "${src}/src/sage_docbuild/generate-references.py" "$SAGE_DOC_SRC_OVERRIDE"
   '';
 
   preConfigure = ''
diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
index c2c58cba67a8..4a3ffe784bda 100644
--- a/pkgs/by-name/sa/sage/sagelib.nix
+++ b/pkgs/by-name/sa/sage/sagelib.nix
@@ -26,6 +26,7 @@
   givaro,
   glpk,
   gsl,
+  highs,
   lapack,
   lcalc,
   libbraiding,
@@ -139,6 +140,7 @@ buildPythonPackage rec {
     givaro
     glpk
     gsl
+    highs
     lapack
     lcalc
     libbraiding
