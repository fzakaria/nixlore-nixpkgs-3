From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] python3Packages.tinygrad: disable one test failing for me
Date: Fri, 11 Dec 2026 15:23:46 +0000
Message-ID: <600851.patch.40439c6304f4@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/40439c6304f477c4ef02f1e66b360ac6e68501c6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems fine on hydra, but locally:

```python
=================================== FAILURES ===================================
________________________ TestFusedQKVRoPE.test_forward _________________________
[gw0] linux -- Python 3.14.10 /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14

self = <test.backend.test_llama_kernels.TestFusedQKVRoPE testMethod=test_forward>

    def test_forward(self):
      Tensor.manual_seed(0)
      B, N, H, H_KV, D = 1, 32, 8, 2, 16
      GROUP = H // H_KV
      freqs_cis = (Tensor.randn(1, N * 2, 1, D // 2, 2) * 0.1).cast(dtypes.bfloat16).contiguous().realize()

      x = self.rand_bf16(B, N, H_KV * (GROUP + 2) * D)
      q, k, v = fused_qkv_rope(x, freqs_cis, H, H_KV, D)
>     Tensor.realize(q, k, v)

test/backend/test_llama_kernels.py:119:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tinygrad/tensor.py:764: in _wrapper
    if TRACEMETA < 1 or _METADATA.get() is not None: return fn(*args, **kwargs)
                                                            ^^^^^^^^^^^^^^^^^^^
/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/contextlib.py:85: in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
tinygrad/tensor.py:424: in realize
    run_linear(*Tensor.linear_with_vars(*to_realize), update_stats=do_update_stats)
tinygrad/engine/realize.py:319: in run_linear
    for call in linear.src: track_stats(ctx, call, perf_counter_us(), pm_exec.rewrite(call, ctx))
                                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^
tinygrad/uop/ops.py:1478: in rewrite
    if (ret:=match(uop, ctx)) is not None and ret is not uop: return ret
             ^^^^^^^^^^^^^^^
<string>:3: in compiled_match
    ???
tinygrad/engine/realize.py:186: in exec_kernel
    rt = get_runtime(device, ast, cache=ctx.cache)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tinygrad/engine/realize.py:128: in get_runtime
    runtime = Device[device].runtime(ast.to_elf())
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tinygrad/device.py:366: in runtime
    def runtime(self, obj:TinyELF) -> Program[Self]: return unwrap(self.runtime_t)(self, obj)
                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tinygrad/runtime/ops_cpu.py:141: in __init__
    self.mem.write(loaded:=self._load(obj.lib, mv_address(self.mem)))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tinygrad/runtime/ops_cpu.py:117: in _load
    def _load(self, lib, base=0): return lib if lib[:4] != libc.ELFMAG.encode() else jit_loader(lib, base=base, link_libs=[self.libm, self.rt_lib])
                                                                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = b'\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x01\x00>\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00...00\x00\x00\x00\x00\x00\x01\x00\x00\x00\x03\x00\x00\x00\x08\x00\x00\x00\x00\x00\x00\x00\x18\x00\x00\x00\x00\x00\x00\x00'
base = 140730234417152
link_libs = [<DLL '/nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libm.so.6', handle 7ffff7fb6eb0 at 0x7fff3e7ab050...'/nix/store/3r57nrabqka34f0rscv7i167sivz3fly-gcc-16.2.0-lib/lib/libgcc_s.so.1', handle 7ffff7fb7440 at 0x7fff3e7aa850>]

    def jit_loader(obj: bytes, base:int=0, link_libs:list[ctypes.CDLL]|None=None) -> bytes:
      image_, _, relocs = elf_loader(obj, link_libs=link_libs)
      image = bytearray(image_)

      def relocate(instr: int, base: int, ploc: int, tgt: int, r_type: int):
        match r_type:
          # https://refspecs.linuxfoundation.org/elf/x86_64-abi-0.95.pdf
          case libc.R_X86_64_PC32: return i2u(32, tgt-ploc)
          case libc.R_X86_64_PLT32: return i2u(32, tgt-ploc-base)
          # https://github.com/ARM-software/abi-aa/blob/main/aaelf64/aaelf64.rst for definitions of relocations
          # https://www.scs.stanford.edu/~zyedidia/arm64/index.html for instruction encodings
          case libc.R_AARCH64_ADR_PREL_PG_HI21:
            rel_pg = (tgt & ~0xFFF) - (ploc & ~0xFFF)
            return instr | (getbits(rel_pg, 12, 13) << 29) | (getbits(rel_pg, 14, 32) << 5)
          case libc.R_AARCH64_ADD_ABS_LO12_NC: return instr | (getbits(tgt, 0, 11) << 10)
          case libc.R_AARCH64_LDST16_ABS_LO12_NC: return instr | (getbits(tgt, 1, 11) << 10)
          case libc.R_AARCH64_LDST32_ABS_LO12_NC: return instr | (getbits(tgt, 2, 11) << 10)
          case libc.R_AARCH64_LDST64_ABS_LO12_NC: return instr | (getbits(tgt, 3, 11) << 10)
          case libc.R_AARCH64_LDST128_ABS_LO12_NC: return instr | (getbits(tgt, 4, 11) << 10)
          case libc.R_AARCH64_CALL26:
            if -(2**25) <= tgt-ploc-base and tgt-ploc-base <= (2**25 - 1) * 4: return instr | getbits(tgt-ploc-base, 2, 27)
            nonlocal image
            # create trampoline:         LDR x17, 8  BR x17
            image += struct.pack("<IIQ", 0x58000051, 0xD61F0220, tgt)
            return instr | getbits(len(image)-ploc-16, 2, 27)
        raise NotImplementedError(f"Encountered unknown relocation type {r_type}")

      # This is needed because we have an object file, not a .so that has all internal references (like loads of constants from .rodata) resolved.
      for ploc,tgt,r_type,r_addend in relocs:
>       image[ploc:ploc+4] = struct.pack("<I", relocate(struct.unpack("<I", image[ploc:ploc+4])[0], base, ploc, tgt+r_addend, r_type))
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       struct.error: 'I' format requires 0 <= number <= 4294967295

tinygrad/runtime/support/elf.py:81: error
=========================== short test summary info ============================
FAILED test/backend/test_llama_kernels.py::TestFusedQKVRoPE::test_forward - struct.error: 'I' format requires 0 <= number <= 4294967295
===== 1 failed, 4500 passed, 779 skipped, 33 xfailed in 1401.97s (0:23:21) =====
```
---
 pkgs/development/python-modules/tinygrad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 7d5916bdff47..cd2fe429d412 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -266,6 +266,8 @@ buildPythonPackage (finalAttrs: {
     "test_pad_replicate_mode"
     # Exception: backward pass tensor 0 failed shape (5,)
     "test_clip"
+    # struct.error: 'I' format requires 0 <= number <= 4294967295
+    "test_forward"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fail with AssertionError
