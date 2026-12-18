From: "guskovd" <guskovd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: broken cross-compilation
Date: Fri, 18 Dec 2026 16:13:59 +0000
Message-ID: <604275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604275
X-GitHub-Login: guskovd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218161359.wzkNv8F-TDsMMIePm_NFwFbeZhjWXkC20HWiE11US9c@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug
```bash
error: Cannot build '/nix/store/k3mh86ckha9khkgi5fin3d66nv1vr3ql-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4az9i42b1rx9z6sj9izw195vx6amf1lw-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-static
         /nix/store/bacfchr988g92nydn839fczfi7qzmim6-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-dev
         /nix/store/c3h14qdm7xbi308465z266jrdjw8lzjs-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-samples
         /nix/store/j9rcydjg28h41015q1aqbm64j65b7xm6-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-include
         /nix/store/s9z0mylgn1my9bpkbpfnh08ypfmgimgf-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-lib
         /nix/store/vpgh43kj4ab3ff570c5n5fkd29zrjc5b-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu
       Last 25 log lines:
       >         add_existing=args.add_existing,
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         extra_args=args.extra_args)
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/9iw8bgdx40v0rgjcqsss11wsjdfjnf73-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 522, in auto_patchelf
       >     dependencies += auto_patchelf_file(
       >                     ~~~~~~~~~~~~~~~~~~^
       >         logger=logger,
       >         ^^^^^^^^^^^^^^
       >     ...<7 lines>...
       >         containing_path=containing_path
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )
       >     ^
       >   File "/nix/store/9iw8bgdx40v0rgjcqsss11wsjdfjnf73-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 487, in auto_patchelf_file
       >     subprocess.run(
       >     ~~~~~~~~~~~~~~^
       >             ["patchelf", "--set-rpath", rpath_str, path.as_posix()] + extra_args,
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >             check=True)
       >             ^^^^^^^^^^^
       >   File "/nix/store/vfk3spaq346vhzk1yyy09gbv8p0v9a3z-python3-3.14.10-env/lib/python3.14/subprocess.py", line 578, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['patchelf', '--set-rpath', '/nix/store/knwvr4a4m76vnn5jibi9nzm262dkvrpr-x86_64-unknown-linux-gnu-gcc-16.2.0-lib/x86_64-unknown-linux-gnu/lib:$ORIGIN', '/nix/store/s9z0mylgn1my9bpkbpfnh08ypfmgimgf-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu-lib/lib/libnvperf_host.so']' returned non-zero exit status 127.
       For full logs, run:
         nix log /nix/store/k3mh86ckha9khkgi5fin3d66nv1vr3ql-cuda13.5-cuda_cupti-13.5.25-x86_64-unknown-linux-gnu.drv
```
### Steps to reproduce
```bash
nix build .#pkgsCross.gnu64.cudaPackages_13_5.cuda_cupti
```
### Minimal reproducer
```nix

```
### Expected behaviour

Working cross-compilation

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261208.4d32be5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1`
 - nixpkgs: `/nix/store/9r075ydffg4gvx5w32rl0hvprm56cq20-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604275
