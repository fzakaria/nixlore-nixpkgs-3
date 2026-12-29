From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtitan: fix attn-gym 0.0.22 compatibility
Date: Tue, 29 Dec 2026 21:25:36 +0000
Message-ID: <609128.patch.8084df34cdc6@nixpkgs.nixlore.dev>
In-Reply-To: <609128@nixpkgs.nixlore.dev>
References: <609128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609128/commits/8084df34cdc64660c52bda7e7e7c4782b6023890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../torchtitan/attn-gym-0.0.22.patch          | 102 ++++++++++++++++++
 .../python-modules/torchtitan/default.nix     |   5 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtitan/attn-gym-0.0.22.patch

diff --git a/pkgs/development/python-modules/torchtitan/attn-gym-0.0.22.patch b/pkgs/development/python-modules/torchtitan/attn-gym-0.0.22.patch
new file mode 100644
index 000000000000..b627622e7f61
--- /dev/null
+++ b/pkgs/development/python-modules/torchtitan/attn-gym-0.0.22.patch
@@ -0,0 +1,102 @@
+--- a/torchtitan/models/common/attn_gym.py
++++ b/torchtitan/models/common/attn_gym.py
+@@ -46,7 +46,8 @@
+         causal_conv1d_decode,
+         paged_causal_conv1d,
+     )
+-    from attn_gym.linear.short_conv.cute import _ConfiguredShortConv, _ShortConv
++    from attn_gym.linear.short_conv.cute import _ShortConv
++    from attn_gym.linear.short_conv.ops import TritonShortConv
+     from attn_gym.sparse import lightning_indexer
+     from attn_gym.sparse.gather_attn import AuxRequest, gather_attn
+ 
+@@ -54,7 +55,6 @@
+     "AuxRequest",
+     "_ChunkGDN",
+     "_ChunkKDA",
+-    "_ConfiguredShortConv",
+     "_ContextParallelChunk",
+     "_FusedGate",
+     "_L2Norm",
+@@ -82,6 +82,7 @@
+     "recurrent_gdn",
+     "recurrent_gdn_decode",
+     "recurrent_kda_decode",
++    "TritonShortConv",
+     "is_missing_kernel",
+     "require_attn_gym",
+ ]
+@@ -90,7 +91,6 @@
+     "AuxRequest": "attn_gym.sparse.gather_attn",
+     "_ChunkGDN": "attn_gym.linear.gdn.ops",
+     "_ChunkKDA": "attn_gym.linear.kda.impl.fused",
+-    "_ConfiguredShortConv": "attn_gym.linear.short_conv.cute",
+     "_ContextParallelChunk": "attn_gym.linear.context_parallel",
+     "_FusedGate": "attn_gym.linear._delta_rule.gate",
+     "_L2Norm": "attn_gym.linear.kda.fwd.triton.l2norm_fwd",
+@@ -118,6 +118,7 @@
+     "recurrent_gdn": "attn_gym.linear",
+     "recurrent_gdn_decode": "attn_gym.linear",
+     "recurrent_kda_decode": "attn_gym.linear.kda",
++    "TritonShortConv": "attn_gym.linear.short_conv.ops",
+ }
+ 
+ 
+--- a/torchtitan/models/common/attention/linear_attention.py
++++ b/torchtitan/models/common/attention/linear_attention.py
+@@ -17,18 +17,18 @@
+ 
+ from torchtitan.distributed.batch_invariant import is_in_batch_invariant_mode
+ from torchtitan.models.common.attn_gym import (
+-    _ConfiguredShortConv,
+     _L2Norm,
+     _ShortConv,
+     is_missing_kernel,
+     KernelOptions,
++    TritonShortConv,
+ )
+ 
+ from .attention import Attention, VarlenAttentionMetadata
+ 
+ # The shared Attention Gym kernels run on rank-local heads inside each family's
+ # local SPMD region. Family modules register their family-specific kernels.
+-for _kernel_function in (_ShortConv, _ConfiguredShortConv, _L2Norm):
++for _kernel_function in (_ShortConv, TritonShortConv, _L2Norm):
+     if not is_missing_kernel(_kernel_function):
+         spmd.register_local_autograd_function(_kernel_function)
+ 
+--- a/tests/unit_tests/cpu/models/common/test_optional_imports.py
++++ b/tests/unit_tests/cpu/models/common/test_optional_imports.py
+@@ -195,7 +195,7 @@
+     pass
+ 
+ attn_gym._ShortConv = Kernel
+-attn_gym._ConfiguredShortConv = (
++attn_gym.TritonShortConv = (
+     OtherKernel if sys.argv[1] == "True" else attn_gym._MissingKernel
+ )
+ register = Mock()
+@@ -382,11 +382,13 @@
+ 
+ short_conv = ModuleType("attn_gym.linear.short_conv.cute")
+ short_conv._ShortConv = Kernel
+-short_conv._ConfiguredShortConv = OtherKernel
++short_conv_ops = ModuleType("attn_gym.linear.short_conv.ops")
++short_conv_ops.TritonShortConv = OtherKernel
+ linear = ModuleType("attn_gym.linear")
+ linear.KernelOptions = object()
+ available = {
+     "attn_gym.linear.short_conv.cute": short_conv,
++    "attn_gym.linear.short_conv.ops": short_conv_ops,
+     "attn_gym.linear": linear,
+ }
+ 
+@@ -401,7 +403,7 @@
+ facade.import_module = load_module
+ facade._BACKEND_ERRORS.clear()
+ facade._BACKEND_KERNELS.clear()
+-for name in ("_ShortConv", "_ConfiguredShortConv", "_L2Norm", "KernelOptions", "_ChunkKDA"):
++for name in ("_ShortConv", "TritonShortConv", "_L2Norm", "KernelOptions", "_ChunkKDA"):
+     facade.__dict__.pop(name, None)
+ register = Mock()
+ spmd.register_local_autograd_function = register
diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 8cf3210e00d2..68022add15be 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-I3zy0FpOV38S0ZdmIT2FKEMTkfzcAuVmzP7MZ5HILdE=";
   };
 
+  patches = [
+    # Backport of https://github.com/pytorch/torchtitan/pull/6960 for attn-gym 0.0.22
+    ./attn-gym-0.0.22.patch
+  ];
+
   # attn-gym 0.0.21 renamed its cudnn GDN/KDA backend to warpdrive
   # https://github.com/meta-pytorch/attention-gym/pull/871
   postPatch = ''
