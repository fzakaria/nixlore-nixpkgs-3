From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mnemosyne: 2.7 - missing dependency googletrans - fails to start
Date: Mon, 17 Feb 2020 00:37:01 +0000
Message-ID: <80324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80324
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Launching `mnemosyne` shows the following error on the terminal.
```
$ mnemosyne 
Warning: Could not import OpenGL. Might cause a black screen on some Linux distributions. Try installing python3-opengl in that case.
Log body:
 An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 397, in initialise
    self.register_components()
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 462, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans'

An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 397, in initialise
    self.register_components()
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 462, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans'
An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 397, in initialise
    self.register_components()
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 462, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/vqsr4rk419dc3y634kzgakvm7ab36m16-mnemosyne-2.7/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans'
```
**To Reproduce**
Steps to reproduce the behavior:
1. `git checkout 21bfc57dd9eb5c7c58b6ab0bfa707cbc7cf04e98`
2. Add location to NIX_PATH as `nixpkgsdev`
3. `nix run nixpkgsdev.mnemosyne`
4. `mnemosyne`

**Expected behavior**
Expected `mnemosyne` to launch.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
`googletrans` is https://pypi.org/project/googletrans/
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.18, NixOS, 19.09.git.ba4e835 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(unode): `"nixos-unstable-18.03pre117690.ab2cc75f78"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mnemosyne
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80324
