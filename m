From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: 620.85.02 open modules deadlock after intermapRegisterDmaMapping failure
Date: Tue, 15 Dec 2026 09:17:27 +0000
Message-ID: <602703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602703
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

On NixOS with the open NVIDIA 620.85.02 modules (`hardware.nvidia.open = true`), a D3D12 game under Proton/vkd3d-proton can hit `intermapRegisterDmaMapping` failures when VRAM is nearly full. After that, exiting or killing the game hangs during teardown: the driver thread spins in `intermapDelDmaMapping`/`btreeUnlink` inside `nvidia_close` while holding the RM rw-semaphore, so other GPU clients (`nvidia-smi`, `nvidia-powerd`, Wine processes) get stuck in D state and only a reboot fixes it.

This matches upstream NVIDIA/open-gpu-kernel-modules#1540 / NVIDIA/open-gpu-kernel-modules#1542.

### Steps to reproduce

1. NixOS unstable with `hardware.nvidia.open = true` and default `nvidia-open` 620.85.02.
2. Run a D3D12 game through Proton/vkd3d-proton on a 6 GB NVIDIA laptop GPU, with VRAM close to full.
3. The kernel logs `intermapRegisterDmaMapping: Failed to insert new mapping node` and `gpu_vaspace.c` assertion failures.
4. Exit or kill the game. Teardown hangs in `nvidia_close`/`btreeUnlink`; `nvidia-smi`, `nvidia-powerd` and Wine processes end up in D state. Reboot is needed.

### Minimal reproducer
```nix
Not easy to make a minimal Nix reproducer; it needs VRAM pressure plus a D3D12/vkd3d-proton workload. Logs below.
```
### Expected behaviour

A failed mapping insert should return an error and release the driver lock. The game should exit and the GPU should not hang.

### Screenshots

_No response_

### Relevant log output
```console
NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  620.85.02  Release Build  (nixbld@)
NVRM: intermapRegisterDmaMapping: Failed to insert new mapping node for range 0xDE79230000-0xDE7923FFFF!
NVRM: intermapRegisterDmaMapping: Failed to insert new mapping node for range 0xDE79210000-0xDE7921FFFF!
NVRM: GPU0 nvAssertFailedNoLog: Assertion failed: NV_OK == status @ gpu_vaspace.c:4155
NVRM: GPU0 nvAssertFailedNoLog: Assertion failed: NV_OK == status @ gpu_vaspace.c:1846
...
INFO: task nvidia-powerd:1486 <reader> blocked on an rw-semaphore likely owned by task main:44440 <writer>
task:main state:R running task pid:44440 tgid:44366
 ? intermapDelDmaMapping+0x7a/0x160 [nvidia]
 ? btreeUnlink+0x47/0x3a0 [nvidia]
 ...
 ? serverFreeDisabledClients+0x10c/0x1c0 [nvidia]
 ? rm_cleanup_file_private+0x18b/0x1d0 [nvidia]
 ? nvidia_close+0x152/0x2a0 [nvidia]
 ? do_exit+0x2d1/0xb70
```
### Additional context

Upstream issue: NVIDIA/open-gpu-kernel-modules#1540. Proposed fix is NVIDIA/open-gpu-kernel-modules#1542 (still open): only unlink `devMemoryTableNode` from `DevMemoryTable` if the insert actually succeeded. CachyOS carries the same patch in CachyOS/CachyOS-PKGBUILDS#2249, and comments on NVIDIA/open-gpu-kernel-modules#1542 report it avoids the freeze on 620.85.02.

nixpkgs moved production to 620.85.02 in #596390; I didn't find an existing issue for this. Locally I applied the NVIDIA/open-gpu-kernel-modules#1542 diff to the open module on 620.85.02 via a `hardware.nvidia.package` override; it builds and keeps the driver version unchanged. Lowering VRAM usage only makes the trigger less likely; that workaround does not fix the corruption, but the NVIDIA/open-gpu-kernel-modules#1542 patch itself fixes the bad unlink.

Note: this English text was translated from my notes by an LLM, so it may read a bit sloppy. I checked the technical details and logs myself.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `NixOS unstable (27.05), Linux 7.3.8-xanmod1`
 - nvidia-open: 620.85.02
 - GPU: NVIDIA RTX 4050 Laptop, 6 GB VRAM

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
GitHub: https://github.com/NixOS/nixpkgs/issues/602703
