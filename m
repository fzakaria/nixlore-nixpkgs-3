From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.torch-geometric: init at 2.3.1
Date: Sat, 02 Sep 2023 03:42:05 +0000
Message-ID: <252880.patch.4e984631c890@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880/commits/4e984631c890336f7d7523f8368aa37889a5c679
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230902034205.7uel4EJO8Nyi30bwtbW6gmE4uPOu87Ww9b1i0PKfHf0@z>

---
 .../torch-geometric/default.nix               | 147 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 149 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-geometric/default.nix

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
new file mode 100644
index 000000000000..5bb0c91e700b
--- /dev/null
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -0,0 +1,147 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, util-linux
+, setuptools
+, ase
+, graphviz
+, h5py
+, huggingface-hub
+, hydra-core
+, jinja2
+, matplotlib
+, networkx
+, numba
+, numpy
+, opt-einsum
+, pandas
+, pgmpy
+, protobuf
+, psutil
+, pyparsing
+, pytorch-lightning
+, rdflib
+, requests
+, scikit-image
+, scikit-learn
+, scipy
+, statsmodels
+, sympy
+, tabulate
+, torch
+, torch-cluster
+, torch-sparse
+, torchmetrics
+, tqdm
+, trimesh
+, yacs
+}:
+
+buildPythonPackage rec {
+  pname = "torch-geometric";
+  version = "2.3.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pyg-team";
+    repo = "pytorch_geometric";
+    rev = "refs/tags/${version}";
+    hash = "sha256-69I54tVnPLz0GSpvgFxhiUkvrUqutRxfBi1TULjfqgw=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    jinja2
+    numpy
+    psutil
+    pyparsing
+    requests
+    scikit-learn
+    scipy
+    torch
+    tqdm
+  ];
+
+  passthru.optional-dependencies = {
+    graphgym = [
+      hydra-core
+      protobuf
+      pytorch-lightning
+      yacs
+    ];
+    modelhub = [
+      huggingface-hub
+    ];
+    full = [
+      ase
+      # captum
+      graphviz
+      h5py
+      matplotlib
+      networkx
+      numba
+      opt-einsum
+      pandas
+      pgmpy
+      # pytorch-memlab
+      rdflib
+      scikit-image
+      statsmodels
+      sympy
+      tabulate
+      torchmetrics
+      trimesh
+    ] ++ passthru.optional-dependencies.graphgym
+      ++ passthru.optional-dependencies.modelhub;
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch-cluster
+    torch-sparse
+  ] ++ lib.optionals stdenv.isLinux [
+    util-linux
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  disabledTests = [
+    # raise urllib.error.URLError
+    "test_appnp"
+    "test_basic_gnn_inference"
+    "test_basic_gnn_inference"
+    "test_citeseer"
+    "test_citeseer_with_full_split"
+    "test_citeseer_with_random_split"
+    "test_cleaned_enzymes"
+    "test_enzymes"
+    "test_enzymes_with_node_attr"
+    "test_hetero_neighbor_loader_on_cora"
+    "test_hgt_loader_on_cora"
+    "test_homo_neighbor_loader_on_cora"
+    "test_mutag"
+    "test_mutag_with_node_attr"
+    "test_neighbor_sampler_on_cora"
+    "test_torch_profile"
+  ];
+
+  pythonImportsCheck = [ "torch_geometric" ];
+
+  meta = with lib; {
+    description = "Graph Neural Network Library for PyTorch";
+    homepage = "https://github.com/pyg-team/pytorch_geometric";
+    changelog = "https://github.com/pyg-team/pytorch_geometric/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5af8eb518bf..5ce058483386 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12924,6 +12924,8 @@ self: super: with self; {
 
   torch-cluster = callPackage ../development/python-modules/torch-cluster { };
 
+  torch-geometric = callPackage ../development/python-modules/torch-geometric { };
+
   torch-scatter = callPackage ../development/python-modules/torch-scatter { };
 
   torch-sparse = callPackage ../development/python-modules/torch-sparse { };
