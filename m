From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 14:46:18 +0000
Message-ID: <6772.c93752742@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93752742
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backtrace

```
Program received signal SIGSEGV, Segmentation fault.
0x00007fffed9f4c90 in dgemm_beta () from /nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib/libopenblas.so.0
(gdb) bt
#0  0x00007fffed9f4c90 in dgemm_beta () from /nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib/libopenblas.so.0
#1  0x00007fffed866fff in dgemm_nn () from /nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib/libopenblas.so.0
#2  0x00007fffed79d868 in cblas_dgemm () from /nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib/libopenblas.so.0
#3  0x00007fffee5ea173 in dotblas_matrixproduct ()
   from /nix/store/bd2rhkv3n2qh0f8cjd8ljy77ay2mfgaf-python3.4-numpy-1.8.2/lib/python3.4/site-packages/numpy/core/_dotblas.cpython-34m.so
#4  0x00007ffff7a49766 in PyEval_EvalFrameEx () from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#5  0x00007ffff7a4a8a2 in PyEval_EvalCodeEx () from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#6  0x00007ffff7a4a96b in PyEval_EvalCode () from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#7  0x00007ffff7a78ec3 in PyRun_InteractiveOneObject ()
   from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#8  0x00007ffff7a7918e in PyRun_InteractiveLoopFlags ()
   from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#9  0x00007ffff7a7a1ce in PyRun_AnyFileExFlags () from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#10 0x00007ffff7a945ae in Py_Main () from /nix/store/8sry8np67szviibfwfpzimhy4208ahsj-python3-3.4.3/lib/libpython3.4m.so.1.0
#11 0x0000000000400c74 in main ()
```
