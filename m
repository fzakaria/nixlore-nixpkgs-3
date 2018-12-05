From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.curtsises fails to install
Date: Wed, 05 Dec 2018 02:57:42 +0000
Message-ID: <51543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51543
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't install python37Packages.curtsies because tests fail. Upstream's tests on 3.7 pass.

### Steps to reproduce

nix-shell -p python37Packages.curtsies

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre161545.7c73f53d836 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre161545.7c73f53d836"`
 - channels(manny): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Build Log
```
❯ nix-shell -p python37Packages.curtsies
these derivations will be built:
  /nix/store/y5rajl7zkh2sf3z1m4v941whaz0awj80-python3.7-curtsies-0.3.0.drv
building '/nix/store/y5rajl7zkh2sf3z1m4v941whaz0awj80-python3.7-curtsies-0.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/05jpvm3bi1i2mf2xyb5jxy97d7vl43yn-curtsies-0.3.0.tar.gz
source root is curtsies-0.3.0
setting SOURCE_DATE_EPOCH to timestamp 1518568442 of file curtsies-0.3.0/setup.cfg
patching sources
configuring
building
pypandoc not installed, using file contents.
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/curtsies
copying curtsies/window.py -> build/lib/curtsies
copying curtsies/termhelpers.py -> build/lib/curtsies
copying curtsies/termformatconstants.py -> build/lib/curtsies
copying curtsies/input.py -> build/lib/curtsies
copying curtsies/formatstringarray.py -> build/lib/curtsies
copying curtsies/formatstring.py -> build/lib/curtsies
copying curtsies/fmtfuncs.py -> build/lib/curtsies
copying curtsies/events.py -> build/lib/curtsies
copying curtsies/escseqparse.py -> build/lib/curtsies
copying curtsies/curtsieskeys.py -> build/lib/curtsies
copying curtsies/configfile_keynames.py -> build/lib/curtsies
copying curtsies/__init__.py -> build/lib/curtsies
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/__init__.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/configfile_keynames.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/curtsieskeys.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/escseqparse.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/events.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/fmtfuncs.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/formatstring.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/formatstringarray.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/input.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/termformatconstants.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/termhelpers.py -> build/bdist.linux-x86_64/wheel/curtsies
copying build/lib/curtsies/window.py -> build/bdist.linux-x86_64/wheel/curtsies
running install_egg_info
running egg_info
writing curtsies.egg-info/PKG-INFO
writing dependency_links to curtsies.egg-info/dependency_links.txt
writing requirements to curtsies.egg-info/requires.txt
writing top-level names to curtsies.egg-info/top_level.txt
reading manifest file 'curtsies.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'curtsies.egg-info/SOURCES.txt'
Copying curtsies.egg-info to build/bdist.linux-x86_64/wheel/curtsies-0.3.0-py3.7.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/curtsies-0.3.0.dist-info/WHEEL
creating 'dist/curtsies-0.3.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'curtsies/__init__.py'
adding 'curtsies/configfile_keynames.py'
adding 'curtsies/curtsieskeys.py'
adding 'curtsies/escseqparse.py'
adding 'curtsies/events.py'
adding 'curtsies/fmtfuncs.py'
adding 'curtsies/formatstring.py'
adding 'curtsies/formatstringarray.py'
adding 'curtsies/input.py'
adding 'curtsies/termformatconstants.py'
adding 'curtsies/termhelpers.py'
adding 'curtsies/window.py'
adding 'curtsies-0.3.0.dist-info/LICENSE'
adding 'curtsies-0.3.0.dist-info/METADATA'
adding 'curtsies-0.3.0.dist-info/WHEEL'
adding 'curtsies-0.3.0.dist-info/top_level.txt'
adding 'curtsies-0.3.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/curtsies-0.3.0/dist /build/curtsies-0.3.0
Processing ./curtsies-0.3.0-py2.py3-none-any.whl
Requirement already satisfied: wcwidth>=0.1.4 in /nix/store/zd9yafz2y3jhp1laalyn2sk3r6fknc1s-python3.7-wcwidth-0.1.7/lib/python3.7/site-packages (from curtsies==0.3.0) (0.1.7)
Requirement already satisfied: typing in /nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages (from curtsies==0.3.0) (3.6.6)
Requirement already satisfied: blessings>=1.5 in /nix/store/gv7y2vbn1n3007i8vrqlwvv8lvwyq0q8-python3.7-blessings-1.6/lib/python3.7/site-packages (from curtsies==0.3.0) (1.6)
Installing collected packages: curtsies
Successfully installed curtsies-0.3.0
/build/curtsies-0.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h3ra1kz7a1hb4b2xw7lcf5fmydiwn1pg-python3.7-curtsies-0.3.0
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3ra1kz7a1hb4b2xw7lcf5fmydiwn1pg-python3.7-curtsies-0.3.0/lib
patching script interpreter paths in /nix/store/h3ra1kz7a1hb4b2xw7lcf5fmydiwn1pg-python3.7-curtsies-0.3.0
checking for references to /build/ in /nix/store/h3ra1kz7a1hb4b2xw7lcf5fmydiwn1pg-python3.7-curtsies-0.3.0...
running install tests
EEEEEEE
======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_configfile_keynames.py", line 5, in <module>
    from curtsies.configfile_keynames import keymap
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_events.py", line 5, in <module>
    from curtsies import events
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_fmtstr.py", line 5, in <module>
    from curtsies.formatstring import (
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_input.py", line 22, in <module>
    from curtsies import events
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_perf.py", line 7, in <module>
    from curtsies.formatstring import (FmtStr, fmtstr, Chunk, linesplit,
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_terminal.py", line 18, in <module>
    from curtsies.window import BaseWindow, FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

======================================================================
ERROR: Failure: AttributeError (type object 'Callable' has no attribute '_abc_registry')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/loader.py", line 417, in loadTestsFromName
    addr.filename, addr.module)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/fyqj577s3jjfjlxjyd6b4z35d6m1y9a9-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 696, in _load
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/curtsies-0.3.0/tests/test_window.py", line 6, in <module>
    from curtsies.window import BaseWindow, FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/build/curtsies-0.3.0/curtsies/window.py", line 13, in <module>
    from .formatstring import fmtstr
  File "/build/curtsies-0.3.0/curtsies/formatstring.py", line 3, in <module>
    from typing import Iterator, Text, Tuple, List, Union, Optional
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1356, in <module>
    class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
  File "/nix/store/fy7m432p8iwzix0hn662whrz6q2rwlnq-python3.7-typing-3.6.6/lib/python3.7/site-packages/typing.py", line 1004, in __new__
    self._abc_registry = extra._abc_registry
AttributeError: type object 'Callable' has no attribute '_abc_registry'

----------------------------------------------------------------------
Ran 7 tests in 0.078s

FAILED (errors=7)
builder for '/nix/store/y5rajl7zkh2sf3z1m4v941whaz0awj80-python3.7-curtsies-0.3.0.drv' failed with exit code 1
error: build of '/nix/store/y5rajl7zkh2sf3z1m4v941whaz0awj80-python3.7-curtsies-0.3.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51543
