From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.soundcard: init at 0.3.3
Date: Sat, 21 Mar 2020 10:44:11 +0000
Message-ID: <83065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83065
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Module is missing but still has some issues. When running a script which uses soundcard module, the depended module cffi throws following error:
```
Traceback (most recent call last):
  File "recognition.py", line 1, in <module>
    import soundcard as sc
  File "/nix/store/ln7n0w4lim2zi585cn1bb2v65zsipvfx-python3-3.7.6-env/lib/python3.7/site-packages/soundcard/__init__.py", line 4, in <module>
    from soundcard.pulseaudio import *
  File "/nix/store/ln7n0w4lim2zi585cn1bb2v65zsipvfx-python3-3.7.6-env/lib/python3.7/site-packages/soundcard/pulseaudio.py", line 16, in <module>
    _pa = _ffi.dlopen('pulse')
  File "/nix/store/ln7n0w4lim2zi585cn1bb2v65zsipvfx-python3-3.7.6-env/lib/python3.7/site-packages/cffi/api.py", line 150, in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
  File "/nix/store/ln7n0w4lim2zi585cn1bb2v65zsipvfx-python3-3.7.6-env/lib/python3.7/site-packages/cffi/api.py", line 832, in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
  File "/nix/store/ln7n0w4lim2zi585cn1bb2v65zsipvfx-python3-3.7.6-env/lib/python3.7/site-packages/cffi/api.py", line 827, in _load_backend_lib
    raise OSError(msg)
OSError: ctypes.util.find_library() did not manage to locate a library called 'pulse'
```
So I'm not sure how I could include libpulse in this case. I already tried to include hacks from i3pystatus to somehow wrap libpulseaudio path into the app :/ https://github.com/NixOS/nixpkgs/blob/6d4f3311d4b5662e2703cfd3278fd78bd972a56c/pkgs/applications/window-managers/i3/pystatus.nix#L27

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83065
base-commit: 66758bc3e597040002ffd9db333f2616184f2454
