From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.bambi: fix pymc 6.5.1 compatibility
Date: Sat, 02 Jan 2027 14:11:20 +0000
Message-ID: <610635.patch.7181b6f10b38@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/7181b6f10b38b1b2abf8130ba617f54ac4669fe6
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bambi/default.nix          |   7 ++
 .../bambi/hsgp-drop-first.patch               | 104 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/development/python-modules/bambi/hsgp-drop-first.patch

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 3ff95e37be46..e19ef736ff3c 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -39,6 +39,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nCgJZNCvmIqBoRrZdZYMXp8NsUN8QPuVVSl8cWdU0rg=";
   };
 
+  patches = [
+    # PyMC 6.5.1 removed `drop_first` from `pm.gp.HSGP`.
+    # Apply it in Bambi instead to preserve model building and prediction behavior.
+    # https://github.com/pymc-devs/pymc/commit/2cc0afecbe6e3bb32ca363e3b9fa6c66fa357579
+    ./hsgp-drop-first.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
diff --git a/pkgs/development/python-modules/bambi/hsgp-drop-first.patch b/pkgs/development/python-modules/bambi/hsgp-drop-first.patch
new file mode 100644
index 000000000000..89af99f217c1
--- /dev/null
+++ b/pkgs/development/python-modules/bambi/hsgp-drop-first.patch
@@ -0,0 +1,104 @@
+diff --git a/bambi/backend/terms.py b/bambi/backend/terms.py
+index 4869cb0e..7529562b 100644
+--- a/bambi/backend/terms.py
++++ b/bambi/backend/terms.py
+@@ -542,12 +542,11 @@ class HSGPTerm:
+                 hsgp = pm.gp.HSGP(
+                     m=list(self.term.m),
+                     L=list(self.term.L[i]),
+-                    drop_first=self.term.drop_first,
+                     cov_func=cov_func,
+                 )
+                 # Notice we pass all the values, for all the groups.
+                 # Then we only keep the ones for the corresponding group.
+-                phi, sqrt_psd = hsgp.prior_linearized(data[self.term.by == i])
++                phi, sqrt_psd = self.term.prior_linearized(hsgp, data[self.term.by == i])
+                 sqrt_psd_list.append(sqrt_psd)
+                 phi_list.append(phi.eval())
+ 
+@@ -559,11 +558,10 @@ class HSGPTerm:
+             self.term.hsgp = pm.gp.HSGP(
+                 m=list(self.term.m),
+                 L=list(self.term.L[0]),
+-                drop_first=self.term.drop_first,
+                 cov_func=cov_func,
+             )
+             # Get prior components
+-            phi, sqrt_psd = self.term.hsgp.prior_linearized(data)
++            phi, sqrt_psd = self.term.prior_linearized(self.term.hsgp, data)
+             phi = phi.eval()
+ 
+         # Build weights coefficient
+diff --git a/bambi/model_components.py b/bambi/model_components.py
+index 4d8fc979..56a0c314 100644
+--- a/bambi/model_components.py
++++ b/bambi/model_components.py
+@@ -262,14 +262,14 @@ class DistributionalComponent:
+                 x_slice_centered = (x_slice.data - term.mean[by_values]) / maximum_distance
+                 phi_list = []
+                 for i, level in enumerate(term.by_levels):
+-                    phi = term.hsgp[level].prior_linearized(x_slice_centered)[0].eval()
++                    phi = term.prior_linearized(term.hsgp[level], x_slice_centered)[0].eval()
+                     phi[by_values != i] = 0
+                     phi_list.append(phi)
+                 phi = np.column_stack(phi_list)
+                 hsgp_to_stack_dims = (f"{term_aliased_name}_by",) + hsgp_to_stack_dims
+             else:
+                 x_slice_centered = (x_slice - term.mean) / maximum_distance
+-                phi = term.hsgp.prior_linearized(x_slice_centered)[0].eval()
++                phi = term.prior_linearized(term.hsgp, x_slice_centered)[0].eval()
+ 
+             # Convert 'phi' to xarray.DataArray for easier math operations
+             # Notice the extra '_' in the dim name for the weights
+diff --git a/bambi/terms/hsgp.py b/bambi/terms/hsgp.py
+index 64bca297..7b044fce 100644
+--- a/bambi/terms/hsgp.py
++++ b/bambi/terms/hsgp.py
+@@ -161,11 +161,18 @@ class HSGPTerm(BaseTerm):
+     @property
+     def coords(self):
+         # This handles univariate and multivariate cases
+-        coords = {f"{self.name}_weights_dim": np.arange(np.prod(self.m))}
++        n_weights = np.prod(self.m) - int(self.drop_first)
++        coords = {f"{self.name}_weights_dim": np.arange(n_weights)}
+         if self.by_levels is not None:
+             coords[f"{self.name}_by"] = self.by_levels
+         return coords
+ 
++    def prior_linearized(self, hsgp, data):
++        """Return the basis and scales, excluding the first one if requested."""
++        phi, sqrt_psd = hsgp.prior_linearized(data)
++        i = int(self.drop_first)
++        return phi[:, i:], sqrt_psd[i:]
++
+     @property
+     def name(self):
+         if self.prefix:
+diff --git a/tests/test_hsgp.py b/tests/test_hsgp.py
+index bce14d5c..5c3b3db1 100644
+--- a/tests/test_hsgp.py
++++ b/tests/test_hsgp.py
+@@ -279,6 +279,23 @@ def test_bad_prior(data_1d_single_group):
+         bmb.Model("y ~ 0 + hsgp(x, m=10, c=2)", data_1d_single_group, priors=priors)
+ 
+ 
++def test_drop_first(data_1d_single_group, mock_pymc_sample):
++    term_name = "hsgp(x, c=1.5, m=10, drop_first=True)"
++    model = bmb.Model(f"y ~ 0 + {term_name}", data_1d_single_group)
++    model.build()
++
++    term = model.components["mu"].terms[term_name]
++    assert np.array_equal(term.coords[f"{term_name}_weights_dim"], np.arange(9))
++    assert model.backend.model[f"{term_name}_weights_raw"].eval().shape == (9,)
++
++    idata = model.fit(tune=10, draws=10, chains=1, random_seed=1234)
++    assert idata.posterior[f"{term_name}_weights"].shape == (1, 10, 9)
++
++    new_data = pd.DataFrame({"x": np.linspace(0, 5, num=10)})
++    new_idata = model.predict(idata, data=new_data, inplace=False)
++    assert new_idata.posterior[term_name].shape == (1, 10, 10)
++
++
+ def test_minimal_1d_predicts(data_1d_single_group, mock_pymc_sample):
+     model = bmb.Model("y ~ 0 + hsgp(x, c=1.5, m=10)", data_1d_single_group)
+     model.build()
