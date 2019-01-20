From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg, mpv: enable hardware-accelerated decoding with CUDA
Date: Sun, 20 Jan 2019 23:52:23 +0000
Message-ID: <54392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54392
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NVIDIA users can now use `mpv --hwdec=nvdec` to play videos that the software decoders cannot keep up with.

I did not touch any configure options, so this should hopefully not cause build errors on unsupported platforms/versions.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested a very similar change applied to `master`, and I don't really have the build resources to test `staging` right now, so I am hoping someone can test this on `staging`.

Test with `mpv --hwdec=nvdec --msg-level=vd=debug ...` and check mpv's output to make sure it doesn't fall back to software decoding.

8K test content that plays fine at 1.0-1.7x on a 1080 Ti:
```
youtube-dl -f 272+251 'https://www.youtube.com/watch?v=5MnVakBk850'
```
Dumb problems that can occur while testing:
```
[vo/gpu/x11] X11 error: BadValue (integer parameter out of range for operation)
...
[vo/gpu] Could not create GLX context!
```
Fix: check `journalctl -b` for NVIDIA version mismatch and reboot to fix.
```
[vd] Looking at hwdec vp9-nvdec...
[vo/gpu/cuda-nvdec] cu->cuInit(0) failed -> CUDA_ERROR_UNKNOWN: unknown error
[vo/gpu/cuda-nvdec] cu->cuCtxPopCurrent(&dummy) failed -> CUDA_ERROR_NOT_INITIALIZED: initialization error
```
Fix: `modprobe nvidia-uvm` if it was previously unloaded or never loaded.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54392
base-commit: 5c09d977c794d9243ddac17f6c429b5432431f8f
