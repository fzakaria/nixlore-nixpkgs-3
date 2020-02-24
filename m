From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.7 -> 2.7.1
Date: Mon, 24 Feb 2020 06:12:49 +0000
Message-ID: <80924.r363182157@nixpkgs.nixlore.dev>
In-Reply-To: <80924@nixpkgs.nixlore.dev>
References: <80924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80924#pullrequestreview-363182157
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80924
1 package built:
mnemosyne
```
already broken on master, with same error:
```
$ ./results/mnemosyne/bin/mnemosyne
Warning: Could not import OpenGL. Might cause a black screen on some Linux distributions. Try installing python3-opengl in that case.
Log body:
 An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 400, in initialise
    self.register_components()
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 465, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans'

An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 400, in initialise
    self.register_components()
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 465, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans'
An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/bin/.mnemosyne-wrapped", line 271, in <module>
    debug_file=options.debug_file)
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 400, in initialise
    self.register_components()
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 465, in register_components
    importlib.import_module(module_name), class_name)
  File "/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/fqxphcqy9ivn1iknjcwsjy7ih78i67vg-mnemosyne-2.7.1/lib/python3.7/site-packages/mnemosyne/libmnemosyne/translators/google_translator.py", line 5, in <module>
    from googletrans import Translator as gTranslator
 ModuleNotFoundError: No module named 'googletrans
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
